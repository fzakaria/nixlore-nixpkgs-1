From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vrcadvert: 1.0.0 -> 1.0.1
Date: Mon, 17 Mar 2025 22:24:04 +0000
Message-ID: <390792.patch.f67f8642bc6c@nixpkgs.nixlore.dev>
In-Reply-To: <390792@nixpkgs.nixlore.dev>
References: <390792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390792/commits/f67f8642bc6cedc75b3ecbe16c5b339f58ce2a37
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 83b94cd3b3dd2c9a7718674c7f31c67c86fc2d56)
---
 pkgs/by-name/vr/vrcadvert/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/vr/vrcadvert/package.nix b/pkgs/by-name/vr/vrcadvert/package.nix
index 95b9ac8b99d6..3ed50b71548b 100644
--- a/pkgs/by-name/vr/vrcadvert/package.nix
+++ b/pkgs/by-name/vr/vrcadvert/package.nix
@@ -8,13 +8,13 @@
 
 buildDotnetModule rec {
   pname = "vrcadvert";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "galister";
     repo = "VrcAdvert";
     tag = "v${version}";
-    hash = "sha256-noIu5LV0yva94Kmdr39zb0kKXDaIrQ8DIplCj3aTIbQ=";
+    hash = "sha256-lrRH+BBeVpYVAdFdlsYVxsBOENZseBVoAxb5v9+E7g8=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
@@ -25,13 +25,6 @@ buildDotnetModule rec {
 
   executables = [ "VrcAdvert" ];
 
-  postPatch = ''
-    substituteInPlace VrcAdvert.csproj \
-      --replace-fail 'net6.0' 'net8.0'
-    substituteInPlace global.json \
-      --replace-fail '6.0.0' '8.0.0'
-  '';
-
   doInstallCheck = true;
   nativeInstallCheckInputs = [
     versionCheckHook
