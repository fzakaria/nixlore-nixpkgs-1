From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cargo-tauri.hook: use finalPackage as cargo-tauri
Date: Sun, 20 Oct 2024 11:18:56 +0000
Message-ID: <350002.patch.b7d366366ba5@nixpkgs.nixlore.dev>
In-Reply-To: <350002@nixpkgs.nixlore.dev>
References: <350002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350002/commits/b7d366366ba55975a9a8bf8340fe0fd3ebdc688f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tauri/package.nix | 107 +++++++++++++-----------
 1 file changed, 57 insertions(+), 50 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
index 1746042b4287..0c04b94ca11a 100644
--- a/pkgs/by-name/ca/cargo-tauri/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri/package.nix
@@ -12,63 +12,70 @@
   webkitgtk_4_0,
 }:
 
-rustPlatform.buildRustPackage rec {
-  pname = "tauri";
-  version = "1.7.1-unstable-2024-08-16";
+let
+  cargo-tauri = rustPlatform.buildRustPackage rec {
+    pname = "tauri";
+    version = "1.7.1-unstable-2024-08-16";
 
-  src = fetchFromGitHub {
-    owner = "tauri-apps";
-    repo = "tauri";
-    rev = "2b61447dfc167ec11724f99671bf9e2de0bf6768";
-    hash = "sha256-gKG7olZuTCkW+SKI3FVZqgS6Pp5hFemRJshdma8rpyg=";
-  };
+    src = fetchFromGitHub {
+      owner = "tauri-apps";
+      repo = "tauri";
+      rev = "2b61447dfc167ec11724f99671bf9e2de0bf6768";
+      hash = "sha256-gKG7olZuTCkW+SKI3FVZqgS6Pp5hFemRJshdma8rpyg=";
+    };
 
-  # Manually specify the sourceRoot since this crate depends on other crates in the workspace. Relevant info at
-  # https://discourse.nixos.org/t/difficulty-using-buildrustpackage-with-a-src-containing-multiple-cargo-workspaces/10202
-  sourceRoot = "${src.name}/tooling/cli";
+    # Manually specify the sourceRoot since this crate depends on other crates in the workspace. Relevant info at
+    # https://discourse.nixos.org/t/difficulty-using-buildrustpackage-with-a-src-containing-multiple-cargo-workspaces/10202
+    sourceRoot = "${src.name}/tooling/cli";
 
-  cargoHash = "sha256-VXg/dAhwPTSrLwJm8HNzAi/sVF9RqgpHIF3PZe1LjSA=";
+    cargoHash = "sha256-VXg/dAhwPTSrLwJm8HNzAi/sVF9RqgpHIF3PZe1LjSA=";
 
-  nativeBuildInputs = [ pkg-config ];
+    nativeBuildInputs = [ pkg-config ];
 
-  buildInputs =
-    [ openssl ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      gtk3
-      libsoup
-      webkitgtk_4_0
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin (
-      with darwin.apple_sdk.frameworks;
-      [
-        CoreServices
-        Security
-        SystemConfiguration
+    buildInputs =
+      [ openssl ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
+        gtk3
+        libsoup
+        webkitgtk_4_0
       ]
-    );
-
-  passthru = {
-    # See ./doc/hooks/tauri.section.md
-    hook = callPackage ./hook.nix { };
+      ++ lib.optionals stdenv.hostPlatform.isDarwin (
+        with darwin.apple_sdk.frameworks;
+        [
+          CoreServices
+          Security
+          SystemConfiguration
+        ]
+      );
 
-    tests = {
-      setupHooks = callPackage ./test-app.nix { };
+    meta = {
+      description = "Build smaller, faster, and more secure desktop applications with a web frontend";
+      homepage = "https://tauri.app/";
+      changelog = "https://github.com/tauri-apps/tauri/releases/tag/tauri-v${version}";
+      license = with lib.licenses; [
+        asl20 # or
+        mit
+      ];
+      maintainers = with lib.maintainers; [
+        dit7ya
+        getchoo
+        happysalada
+      ];
+      mainProgram = "cargo-tauri";
     };
   };
+in
 
-  meta = {
-    description = "Build smaller, faster, and more secure desktop applications with a web frontend";
-    homepage = "https://tauri.app/";
-    changelog = "https://github.com/tauri-apps/tauri/releases/tag/tauri-v${version}";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
-    maintainers = with lib.maintainers; [
-      dit7ya
-      getchoo
-      happysalada
-    ];
-    mainProgram = "cargo-tauri";
-  };
-}
+# We use overrideAttrs, since we can't directly use the finalAttrs pattern with buildRustPackage
+cargo-tauri.overrideAttrs (
+  finalAttrs: prevAttrs: {
+    passthru = {
+      # See ./doc/hooks/tauri.section.md
+      hook = callPackage ./hook.nix { cargo-tauri = finalAttrs.finalPackage; };
+
+      tests = {
+        setupHooks = callPackage ./test-app.nix { cargo-tauri = finalAttrs.finalPackage; };
+      };
+    };
+  }
+)
