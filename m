From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ivyterm: 0-unstable-2024-10-23 > 1.0.0
Date: Fri, 20 Dec 2024 18:10:56 +0000
Message-ID: <366885.patch.5631a611006e@nixpkgs.nixlore.dev>
In-Reply-To: <366885@nixpkgs.nixlore.dev>
References: <366885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366885/commits/5631a611006e6cfebcaaf69f5b9a93f60523ed59
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ivyterm: 0-unstable-2024-10-23 > 1.0.0

ivyterm: add passthru script
---
 pkgs/by-name/iv/ivyterm/package.nix | 34 ++++++++++++++++-------------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/iv/ivyterm/package.nix b/pkgs/by-name/iv/ivyterm/package.nix
index b5c7c26f09ce..56cac36495a3 100644
--- a/pkgs/by-name/iv/ivyterm/package.nix
+++ b/pkgs/by-name/iv/ivyterm/package.nix
@@ -4,27 +4,25 @@
   fetchFromGitHub,
   pkg-config,
   wrapGAppsHook4,
-  cairo,
-  gdk-pixbuf,
-  glib,
-  gtk4,
   libadwaita,
-  pango,
   vte-gtk4,
+  openssl,
+  nix-update-script,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage rec {
   pname = "ivyterm";
-  version = "0-unstable-2024-10-23";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "Tomiyou";
     repo = "ivyterm";
-    rev = "13ee76dfc88bc92807e328991c7a8586a5b13ac7";
-    hash = "sha256-RVHGDgaNYhR/eGTu4bhJvEfd14qFP+u8ApItVc00Bm8=";
+    tag = "v${version}";
+    hash = "sha256-2wOTUJRFtT7lJ8Km7J7qT6CIRi7wZmNAp1UHfrksyss=";
   };
 
-  cargoHash = "sha256-tdaI0diwRjqERmAiuKFhMw4AeqxgMq8YMsZWBjsmd0U=";
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-SyyXpV4BfXFm5SHsrXHVNXFm8xM1gBv9lBRXuHVN+lQ=";
 
   nativeBuildInputs = [
     pkg-config
@@ -32,18 +30,24 @@ rustPlatform.buildRustPackage {
   ];
 
   buildInputs = [
-    cairo
-    gdk-pixbuf
-    glib
-    gtk4
+    openssl
     libadwaita
-    pango
     vte-gtk4
   ];
 
+  postInstall = ''
+    install -D data/com.tomiyou.ivyTerm.desktop -t $out/share/applications
+    install -D data/com.tomiyou.ivyTerm.svg -t $out/share/icons
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Terminal emulator implemented in gtk4-rs and VTE4";
     homepage = "https://github.com/Tomiyou/ivyterm";
+    changelog = "https://github.com/Tomiyou/ivyterm/releases/tag/${src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ genga898 ];
     mainProgram = "ivyterm";
