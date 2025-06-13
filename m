From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] snx-rs: fix wrapping
Date: Fri, 13 Jun 2025 20:06:17 +0000
Message-ID: <416534.patch.9a9f3bceba00@nixpkgs.nixlore.dev>
In-Reply-To: <416534@nixpkgs.nixlore.dev>
References: <416534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416534/commits/9a9f3bceba00f8f252667dc647d251d41d7446a5
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snx-rs/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/sn/snx-rs/package.nix b/pkgs/by-name/sn/snx-rs/package.nix
index 634bbb565efd..2c42c4dfdedc 100644
--- a/pkgs/by-name/sn/snx-rs/package.nix
+++ b/pkgs/by-name/sn/snx-rs/package.nix
@@ -12,8 +12,10 @@
   libsoup_3,
   openssl,
   pkg-config,
+  qt6,
   rustPlatform,
   webkitgtk_4_1,
+  wrapGAppsHook4,
   graphene,
   nix-update-script,
   versionCheckHook,
@@ -34,6 +36,8 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [
     iproute2
     pkg-config
+    qt6.wrapQtAppsHook
+    wrapGAppsHook4
   ];
 
   buildInputs = [
@@ -66,6 +70,12 @@ rustPlatform.buildRustPackage rec {
   versionCheckProgram = "${placeholder "out"}/bin/snx-rs";
   versionCheckProgramArg = "--version";
 
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  dontWrapGApps = true;
+
   meta = {
     description = "Open source Linux client for Checkpoint VPN tunnels";
     homepage = "https://github.com/ancwrd1/snx-rs";
