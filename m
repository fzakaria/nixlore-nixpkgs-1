From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frei0r: remove unused pcre dependency
Date: Sat, 10 May 2025 09:55:41 +0000
Message-ID: <405850.patch.a394a72a6cfa@nixpkgs.nixlore.dev>
In-Reply-To: <405850@nixpkgs.nixlore.dev>
References: <405850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405850/commits/a394a72a6cfa7e5c4e1eb0b396f001285d4abff6
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the pcre dependency for frei0r was unused.
It was introduced in #136395, with no mentions of pcre in the upstream repo.
I suspect it might have been necessary for OpenCV at the time.
---
 pkgs/by-name/fr/frei0r/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fr/frei0r/package.nix b/pkgs/by-name/fr/frei0r/package.nix
index 77df045e964d..e9ebe6fd03d8 100644
--- a/pkgs/by-name/fr/frei0r/package.nix
+++ b/pkgs/by-name/fr/frei0r/package.nix
@@ -6,7 +6,6 @@
   cairo,
   cmake,
   opencv,
-  pcre,
   pkg-config,
   cudaSupport ? config.cudaSupport,
   cudaPackages,
@@ -31,7 +30,6 @@ stdenv.mkDerivation rec {
     [
       cairo
       opencv
-      pcre
     ]
     ++ lib.optionals cudaSupport [
       cudaPackages.cuda_cudart
