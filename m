From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcsx2: unpin LLVM17
Date: Tue, 07 Jan 2025 11:58:12 +0000
Message-ID: <371764.patch.5378464c84ab@nixpkgs.nixlore.dev>
In-Reply-To: <371764@nixpkgs.nixlore.dev>
References: <371764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371764/commits/5378464c84ab78db4ae299c33837ce43bd600729
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcsx2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
index 17c7245f4b2a..90913058a69d 100644
--- a/pkgs/by-name/pc/pcsx2/package.nix
+++ b/pkgs/by-name/pc/pcsx2/package.nix
@@ -12,7 +12,7 @@
   libbacktrace,
   libpcap,
   libwebp,
-  llvmPackages_17,
+  llvmPackages,
   lz4,
   makeWrapper,
   pkg-config,
@@ -37,7 +37,7 @@ let
     wrapQtAppsHook
     ;
 in
-llvmPackages_17.stdenv.mkDerivation (finalAttrs: {
+llvmPackages.stdenv.mkDerivation (finalAttrs: {
   inherit (sources.pcsx2) pname version src;
 
   patches = [
