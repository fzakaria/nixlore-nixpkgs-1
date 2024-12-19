From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vrcadvert: .NET 6 -> .NET 8
Date: Thu, 19 Dec 2024 15:19:40 +0000
Message-ID: <366571.patch.a32e66c9cf97@nixpkgs.nixlore.dev>
In-Reply-To: <366571@nixpkgs.nixlore.dev>
References: <366571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366571/commits/a32e66c9cf975ba6212ce07056ac142cd3934857
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4674410ccdead236b94e6bf25aabb7dcdf1746a8)
---
 pkgs/by-name/vr/vrcadvert/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vr/vrcadvert/package.nix b/pkgs/by-name/vr/vrcadvert/package.nix
index cac7a9d85fd3..29939130f190 100644
--- a/pkgs/by-name/vr/vrcadvert/package.nix
+++ b/pkgs/by-name/vr/vrcadvert/package.nix
@@ -17,12 +17,21 @@ buildDotnetModule rec {
     hash = "sha256-noIu5LV0yva94Kmdr39zb0kKXDaIrQ8DIplCj3aTIbQ=";
   };
 
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
+  dotnet-sdk = dotnetCorePackages.sdk_8_0;
+  dotnet-runtime = dotnetCorePackages.runtime_8_0;
+  dotnetFlags = [ "-p:RuntimeFrameworkVersion=${dotnet-runtime.version}" ];
 
   nugetDeps = ./deps.nix;
 
   executables = [ "VrcAdvert" ];
 
+  postPatch = ''
+    substituteInPlace VrcAdvert.csproj \
+      --replace-fail 'net6.0' 'net8.0'
+    substituteInPlace global.json \
+      --replace-fail '6.0.0' '8.0.0'
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [
     versionCheckHook
