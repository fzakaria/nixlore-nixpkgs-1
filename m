From: "Brenden Matthews" <brenden@ellipsislabs.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm: fix crossbuilding on Darwin
Date: Thu, 13 Feb 2025 22:15:04 +0000
Message-ID: <381878.patch.54162023c792@nixpkgs.nixlore.dev>
In-Reply-To: <381878@nixpkgs.nixlore.dev>
References: <381878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381878/commits/54162023c79218c08f8e764c152cb45daad3e9be
X-GitHub-Login: brndnmtthws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `--build-id=sha1` flag isn't supported on Darwin, and we need to
check that neither the host or build platform is Darwin.
---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 2e248209819a..74dc6c5709d4 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -329,7 +329,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   # E.g. Mesa uses the build-id as a cache key (see #93946):
-  LDFLAGS = optionalString (enableSharedLibraries && !stdenv.hostPlatform.isDarwin) "-Wl,--build-id=sha1";
+  LDFLAGS = optionalString (enableSharedLibraries && !stdenv.hostPlatform.isDarwin && !stdenv.buildPlatform.isDarwin) "-Wl,--build-id=sha1";
 
   cmakeBuildType = if debugVersion then "Debug" else "Release";
 
