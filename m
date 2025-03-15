From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bsky-cli: init at 0.0.73
Date: Sat, 15 Mar 2025 17:13:46 +0000
Message-ID: <390182.patch.bdac088588fd@nixpkgs.nixlore.dev>
In-Reply-To: <390182@nixpkgs.nixlore.dev>
References: <390182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390182/commits/bdac088588fd60b64401675eb4fb7e69c8757b7e
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bsky-cli/package.nix | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/bs/bsky-cli/package.nix

diff --git a/pkgs/by-name/bs/bsky-cli/package.nix b/pkgs/by-name/bs/bsky-cli/package.nix
new file mode 100644
index 000000000000..d03fe6ba18e8
--- /dev/null
+++ b/pkgs/by-name/bs/bsky-cli/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  libpcap,
+  versionCheckHook,
+  nix-update-script,
+}:
+let
+  version = "0.0.73";
+in
+buildGoModule {
+  pname = "bsky-cli";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "mattn";
+    repo = "bsky";
+    tag = "v${version}";
+    hash = "sha256-GTuF/ZbZ84tTcbjp8eXKdpUGCsOkg2rxEcslKTsgpu4=";
+  };
+
+  vendorHash = "sha256-dLhrPHjhEHEJOokkjll1Z+zhDlBXuhlJJBtCFXfhyws=";
+
+  buildInputs = [
+    libpcap
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/bsky";
+  versionCheckProgramArg = [ "--version" ];
+  nativeBuildInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A cli application for bluesky social";
+    homepage = "https://github.com/mattn/bsky";
+    changelog = "https://github.com/mattn/bsky/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ isabelroses ];
+    mainProgram = "bsky";
+  };
+}
