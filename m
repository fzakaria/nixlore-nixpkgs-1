From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exatorrent: init at 1.3.0
Date: Mon, 21 Apr 2025 12:54:25 +0000
Message-ID: <400526.patch.ff53ebdc4859@nixpkgs.nixlore.dev>
In-Reply-To: <400526@nixpkgs.nixlore.dev>
References: <400526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400526/commits/ff53ebdc485947a8e19a97f677ea78a6a43b4131
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exatorrent/package.nix | 79 ++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/ex/exatorrent/package.nix

diff --git a/pkgs/by-name/ex/exatorrent/package.nix b/pkgs/by-name/ex/exatorrent/package.nix
new file mode 100644
index 000000000000..d02f363d5c4d
--- /dev/null
+++ b/pkgs/by-name/ex/exatorrent/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  npmHooks,
+  nodejs,
+  withUI ? true,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "exatorrent";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "varbhat";
+    repo = "exatorrent";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FvL3ekpj1HwARgY3vj0xAwCgDBa97OqtFFY4rSBKr50=";
+  };
+
+  nativeBuildInputs = lib.optionals withUI [
+    npmHooks.npmConfigHook
+    nodejs
+  ];
+
+  npmRoot = "internal/web";
+
+  npmDeps =
+    if withUI then
+      fetchNpmDeps {
+        name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+        inherit (finalAttrs) src;
+        sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
+        hash = "sha256-eNrBKTW4KlLNf/Y9NTvGt5r28MG7SLGzUi+p9mOyrmI=";
+      }
+    else
+      null;
+
+  preBuild = lib.optionalString withUI ''
+    pushd "$npmRoot"
+    npm run build
+    popd
+  '';
+
+  # I dislike the fact that buildGoModule's fetcher FOD automatically inherits some attrs from the non-FOD part
+  overrideModAttrs = prev: {
+    nativeBuildInputs = lib.filter (e: e != npmHooks.npmConfigHook) prev.nativeBuildInputs;
+    preBuild = "";
+  };
+
+  vendorHash = "sha256-fE+GVQ2HAfElO1UDmDMeu2ca7t5yNs83CXhqgT0t1Js=";
+
+  tags = lib.optionals (!withUI) [ "noui" ];
+
+  ldflags =
+    [
+      "-s"
+      "-w"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isGnu [
+      # upstream also tries to compile statically if possible
+      "-extldflags '-static'"
+    ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isGnu [
+    stdenv.cc.libc.static
+  ];
+
+  meta = {
+    changelog = "https://github.com/varbhat/exatorrent/releases/tag/${finalAttrs.src.tag}";
+    description = "Self-hostable, easy-to-use, lightweight, and feature-rich torrent client written in Go";
+    homepage = "https://github.com/varbhat/exatorrent/";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "exatorrent";
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+})
