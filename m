From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/54] cmake: remove obsolete `-Wno-elaborated-enum-base`
Date: Sat, 29 Mar 2025 22:09:59 +0000
Message-ID: <394444.patch.f8cbf5c164f0@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444/commits/f8cbf5c164f000188ac1180bb12b7b6fa5518a17
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was introduced for LLVM 11 in
982f7228ffd01450338384a81b31f6527d674574, but the package builds fine
with LLVM 21 without i.
---
 pkgs/by-name/cm/cmake/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 01cf2265ee65..a980f7623ddd 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -137,7 +137,6 @@ stdenv.mkDerivation (finalAttrs: {
   configurePlatforms = [ ];
 
   configureFlags = [
-    "CXXFLAGS=-Wno-elaborated-enum-base"
     "--docdir=share/doc/${finalAttrs.pname}-${finalAttrs.version}"
   ]
   ++ (
