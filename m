From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] wezterm: split headless variant in its own file
Date: Sat, 04 Jan 2025 12:00:26 +0000
Message-ID: <370838.patch.3b4a942ab4ec@nixpkgs.nixlore.dev>
In-Reply-To: <370838@nixpkgs.nixlore.dev>
References: <370838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370838/commits/3b4a942ab4ec7d0e3a79c0caf158b65edf877048
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/headless.nix | 36 ++++++++++++++++++++++++++++
 pkgs/by-name/we/wezterm/package.nix  | 32 +++++--------------------
 2 files changed, 42 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/by-name/we/wezterm/headless.nix

diff --git a/pkgs/by-name/we/wezterm/headless.nix b/pkgs/by-name/we/wezterm/headless.nix
new file mode 100644
index 000000000000..dd2a4a0b8c03
--- /dev/null
+++ b/pkgs/by-name/we/wezterm/headless.nix
@@ -0,0 +1,36 @@
+{
+  openssl,
+  pkg-config,
+  rustPlatform,
+  wezterm,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "wezterm-headless";
+  inherit (wezterm)
+    version
+    src
+    postPatch
+    cargoHash
+    useFetchCargoVendor
+    meta
+    ;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  cargoBuildFlags = [
+    "--package"
+    "wezterm"
+    "--package"
+    "wezterm-mux-server"
+  ];
+
+  doCheck = false;
+
+  postInstall = ''
+    install -Dm644 assets/shell-integration/wezterm.sh -t $out/etc/profile.d
+    install -Dm644 ${wezterm.passthru.terminfo}/share/terminfo/w/wezterm -t $out/share/terminfo/w
+  '';
+}
diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index 1fc18b150e0e..d4f3af0c5846 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -19,6 +19,7 @@
   unstableGitUpdater,
   vulkan-loader,
   wayland,
+  wezterm,
   xcbutil,
   xcbutilimage,
   xcbutilkeysyms,
@@ -116,34 +117,13 @@ rustPlatform.buildRustPackage rec {
 
   passthru = {
     # the headless variant is useful when deploying wezterm's mux server on remote severs
-    headless = rustPlatform.buildRustPackage {
-      pname = "${pname}-headless";
+    headless = import ./headless.nix {
       inherit
-        version
-        src
-        postPatch
-        cargoHash
-        useFetchCargoVendor
-        meta
+        openssl
+        pkg-config
+        rustPlatform
+        wezterm
         ;
-
-      nativeBuildInputs = [ pkg-config ];
-
-      buildInputs = [ openssl ];
-
-      cargoBuildFlags = [
-        "--package"
-        "wezterm"
-        "--package"
-        "wezterm-mux-server"
-      ];
-
-      doCheck = false;
-
-      postInstall = ''
-        install -Dm644 assets/shell-integration/wezterm.sh -t $out/etc/profile.d
-        install -Dm644 ${passthru.terminfo}/share/terminfo/w/wezterm -t $out/share/terminfo/w
-      '';
     };
 
     terminfo =
