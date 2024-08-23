From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/36] dotnet-fixup-hook: obey dontFixup
Date: Fri, 23 Aug 2024 17:54:42 +0000
Message-ID: <336824.patch.c1ee815d03c8@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824/commits/c1ee815d03c88381f6d01da2c47b0a038540ae04
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh       | 2 +-
 pkgs/by-name/ne/nexusmods-app/package.nix                       | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
index ca16993388ff..7b01a9f2c4c3 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
@@ -94,6 +94,6 @@ dotnetFixupHook() {
     fi
 }
 
-if [[ -z "${dontDotnetFixup-}" ]]; then
+if [[ -z "${dontFixup-}" && -z "${dontDotnetFixup-}" ]]; then
     preFixupPhases+=" dotnetFixupHook"
 fi
diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index 6d07a5b93f9e..c2d787123624 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -1,5 +1,6 @@
 {
   _7zz,
+  avalonia,
   buildDotnetModule,
   copyDesktopItems,
   desktop-file-utils,
