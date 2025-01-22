From: "wuyoli" <wuyoli@tilde.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] elmerfem: fix build
Date: Wed, 22 Jan 2025 21:28:34 +0000
Message-ID: <375938.patch.9d6d377ddc59@nixpkgs.nixlore.dev>
In-Reply-To: <375938@nixpkgs.nixlore.dev>
References: <375938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375938/commits/9d6d377ddc59b586461c6b3fd9a4e494fbdebe3a
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elmerfem/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/el/elmerfem/package.nix b/pkgs/by-name/el/elmerfem/package.nix
index 820781d98759..6c467fc19761 100644
--- a/pkgs/by-name/el/elmerfem/package.nix
+++ b/pkgs/by-name/el/elmerfem/package.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation rec {
 
   storepath = placeholder "out";
 
+  NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+
   cmakeFlags = [
     "-DELMER_INSTALL_LIB_DIR=${storepath}/lib"
     "-DWITH_OpenMP:BOOLEAN=TRUE"
