From: "miampf" <miampf@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanri: init at 0.8.1
Date: Fri, 04 Jul 2025 19:31:23 +0000
Message-ID: <422496.patch.9acee8ea5cfa@nixpkgs.nixlore.dev>
In-Reply-To: <422496@nixpkgs.nixlore.dev>
References: <422496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422496/commits/9acee8ea5cfa40516576b7f909787c4b0ccfb072
X-GitHub-Login: miampf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanri/package.nix | 72 +++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/ka/kanri/package.nix

diff --git a/pkgs/by-name/ka/kanri/package.nix b/pkgs/by-name/ka/kanri/package.nix
new file mode 100644
index 000000000000..beaf4956cbe2
--- /dev/null
+++ b/pkgs/by-name/ka/kanri/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchYarnDeps,
+  fetchFromGitHub,
+  cargo-tauri,
+  glib-networking,
+  yarnConfigHook,
+  yarnBuildHook,
+  openssl,
+  pkg-config,
+  webkitgtk_4_1,
+  wrapGAppsHook4,
+  nix-update-script,
+  nodejs,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kanri";
+  version = "0.8.1";
+  src = fetchFromGitHub {
+    owner = "kanriapp";
+    repo = "kanri";
+    tag = "app-v${finalAttrs.version}";
+    hash = "sha256-pP+q9AD2WATFYWHFitcrebN8y6iGCyXqmQYXCs9Ytf0=";
+  };
+
+  cargoHash = "sha256-JLv4YC40VcRMQVgJnunLkFIEfLKUTEDBgNMV6NmMAzA=";
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-z0RLQ6n3hdsaBy3BiIOpuvpPBq3ST02r7lfsGfJypb8=";
+  };
+
+  nativeBuildInputs =
+    [
+      nodejs
+      cargo-tauri.hook
+
+      yarnConfigHook
+      yarnBuildHook
+
+      pkg-config
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      wrapGAppsHook4
+    ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    glib-networking
+    openssl
+    webkitgtk_4_1
+  ];
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  passthru.updateScript = nix-update-script { };
+
+  preBuild = ''
+    yarn --offline generate
+  '';
+
+  meta = {
+    description = "Modern, minimalist Kanban board that works offline";
+    homepage = "https://www.kanriapp.com/";
+    license = lib.licenses.unfree;
+    mainProgram = "kanri";
+    maintainers = with lib.maintainers; [ miampf ];
+  };
+})
