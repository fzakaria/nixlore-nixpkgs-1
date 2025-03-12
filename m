From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wluma: 4.6.1 -> 4.9.0
Date: Wed, 12 Mar 2025 19:55:37 +0000
Message-ID: <389340.patch.634ea3f27d51@nixpkgs.nixlore.dev>
In-Reply-To: <389340@nixpkgs.nixlore.dev>
References: <389340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389340/commits/634ea3f27d51af273f46a81c26d8f4df9eef5640
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wluma/package.nix | 31 ++++++++++---------------------
 1 file changed, 10 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/wl/wluma/package.nix b/pkgs/by-name/wl/wluma/package.nix
index e8cba7a25bcd..7de4756258e2 100644
--- a/pkgs/by-name/wl/wluma/package.nix
+++ b/pkgs/by-name/wl/wluma/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   makeWrapper,
   rustPlatform,
@@ -17,30 +16,26 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wluma";
-  version = "4.6.1";
+  version = "4.9.0";
 
   src = fetchFromGitHub {
     owner = "maximbaz";
     repo = "wluma";
-    rev = version;
-    sha256 = "sha256-ds/qBaQNyZ/HdetI1QdJOZcjVotz4xHgoIIuWI9xOEg=";
+    tag = version;
+    hash = "sha256-K/AJP+2J+u83sCCbyXvCLh51Ip979nSnb0bjT22Y2+0=";
   };
 
   postPatch = ''
-    substituteInPlace Makefile --replace \
-      'target/release/$(BIN)' \
-      'target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/$(BIN)'
-
     # Needs chmod and chgrp
-    substituteInPlace 90-wluma-backlight.rules --replace \
+    substituteInPlace 90-wluma-backlight.rules --replace-fail \
       'RUN+="/bin/' 'RUN+="${coreutils}/bin/'
 
-    substituteInPlace wluma.service --replace \
+    substituteInPlace wluma.service --replace-fail \
       'ExecStart=/usr/bin/wluma' 'ExecStart=${placeholder "out"}/bin/wluma'
   '';
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-1zBp6eTkIDSMzNN5jKKu6lZVzzBJY+oB6y5UESlm/yA=";
+  cargoHash = "sha256-+uJ9SytwucYiuzTwdKTAfHb81LyV9NZmGOlzm6Qjftw=";
 
   nativeBuildInputs = [
     makeWrapper
@@ -56,12 +51,6 @@ rustPlatform.buildRustPackage rec {
     dbus
   ];
 
-  postBuild = ''
-    make docs
-  '';
-
-  dontCargoInstall = true;
-  installFlags = [ "PREFIX=${placeholder "out"}" ];
   postInstall = ''
     wrapProgram $out/bin/wluma \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}"
@@ -69,18 +58,18 @@ rustPlatform.buildRustPackage rec {
 
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "Automatic brightness adjustment based on screen contents and ALS";
     homepage = "https://github.com/maximbaz/wluma";
     changelog = "https://github.com/maximbaz/wluma/releases/tag/${version}";
-    license = licenses.isc;
-    maintainers = with maintainers; [
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [
       yshym
       jmc-figueira
       atemu
       Rishik-Y
     ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
     mainProgram = "wluma";
   };
 }
