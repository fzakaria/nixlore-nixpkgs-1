From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] famistudio: 4.2.1 -> 4.3.0
Date: Fri, 20 Dec 2024 12:59:48 +0000
Message-ID: <366804.patch.f48c700012b8@nixpkgs.nixlore.dev>
In-Reply-To: <366804@nixpkgs.nixlore.dev>
References: <366804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366804/commits/f48c700012b8d79922142c1ef6f898d0bcb26963
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/famistudio/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/famistudio/package.nix b/pkgs/by-name/fa/famistudio/package.nix
index 7b3e14abe957..cd115bbcc338 100644
--- a/pkgs/by-name/fa/famistudio/package.nix
+++ b/pkgs/by-name/fa/famistudio/package.nix
@@ -28,13 +28,13 @@ let
 in
 buildDotnetModule (finalAttrs: {
   pname = "famistudio";
-  version = "4.2.1";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "BleuBleu";
     repo = "FamiStudio";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-WYy/6cWQg3Ayok/eAdnvlWAvdcuhy/sdlWOVvaYcPkc=";
+    hash = "sha256-Ldht7w1qgLTiqbRUJJvFQgl1VW6k+14w/jz58kAeMl0=";
   };
 
   postPatch =
@@ -132,8 +132,6 @@ buildDotnetModule (finalAttrs: {
   projectFile = "FamiStudio/${csprojName}.csproj";
   nugetDeps = ./deps.json;
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
-  dotnetFlags = [ "-p:TargetFramework=net8.0" ];
 
   runtimeDeps = lib.optionals stdenvNoCC.hostPlatform.isLinux [
     libglvnd
