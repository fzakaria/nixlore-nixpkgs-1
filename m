From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vrcadvert: 1.0.0 -> 1.0.1
Date: Mon, 17 Mar 2025 18:22:32 +0000
Message-ID: <390726.patch.83b94cd3b3dd@nixpkgs.nixlore.dev>
In-Reply-To: <390726@nixpkgs.nixlore.dev>
References: <390726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390726/commits/83b94cd3b3dd2c9a7718674c7f31c67c86fc2d56
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrcadvert/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/vr/vrcadvert/package.nix b/pkgs/by-name/vr/vrcadvert/package.nix
index 90d9f0bf2ba4..5e814c114d90 100644
--- a/pkgs/by-name/vr/vrcadvert/package.nix
+++ b/pkgs/by-name/vr/vrcadvert/package.nix
@@ -9,13 +9,13 @@
 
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
@@ -26,13 +26,6 @@ buildDotnetModule rec {
 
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
