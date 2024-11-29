From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-rs: enable build on Darwin
Date: Fri, 29 Nov 2024 13:46:11 +0000
Message-ID: <360126.patch.e9d068b8f024@nixpkgs.nixlore.dev>
In-Reply-To: <360126@nixpkgs.nixlore.dev>
References: <360126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360126/commits/e9d068b8f024fec604fb126c6625ff9706c1a9a9
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-rs/package.nix | 30 ++++++++++++++++------------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
index b9900f4a081c..bdaf6aace278 100644
--- a/pkgs/by-name/cl/clash-rs/package.nix
+++ b/pkgs/by-name/cl/clash-rs/package.nix
@@ -7,18 +7,20 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "clash-rs";
-  version = "0.7.1";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "Watfaq";
     repo = "clash-rs";
     rev = "refs/tags/v${version}";
-    hash = "sha256-H76ErJQ+qKC3mt3IzNCPldAwlj7NnYUcLzUuOYykxnE=";
+    hash = "sha256-SJ3NhLiDA0iRgq9pKB/CeltPE2ewbY+z1NBQriebNi0=";
   };
 
   useFetchCargoVendor = true;
 
-  cargoHash = "sha256-yU5ioAuCJRuYKNOdd381W07Ua+c2me+wHFOMukTVVqM=";
+  cargoHash = "sha256-XZd3dah6c0jg5en/7fHAXz8iSb7AMJPvPZViXHTdEbw=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   env = {
     PROTOC = "${protobuf}/bin/protoc";
@@ -26,26 +28,28 @@ rustPlatform.buildRustPackage rec {
     RUSTC_BOOTSTRAP = 1;
   };
 
-  doInstallCheck = true;
-
-  dontCargoCheck = true; # test failed
-
-  versionCheckProgramArg = "--version";
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
   buildFeatures = [
     "shadowsocks"
     "tuic"
     "onion"
   ];
 
+  dontCargoCheck = true; # test failed
+
+  postInstall = ''
+    # Align with upstream
+    ln -s "$out/bin/clash-rs" "$out/bin/clash"
+  '';
+
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
   meta = {
     description = "Custom protocol, rule based network proxy software";
     homepage = "https://github.com/Watfaq/clash-rs";
-    mainProgram = "clash-rs";
+    mainProgram = "clash";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ aucub ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
