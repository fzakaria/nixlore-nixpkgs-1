From: "wuyoli" <wuyoli@tilde.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmerfem: fix build
Date: Wed, 29 Jan 2025 21:54:26 +0000
Message-ID: <377826.patch.f8c4cee9a7b0@nixpkgs.nixlore.dev>
In-Reply-To: <377826@nixpkgs.nixlore.dev>
References: <377826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377826/commits/f8c4cee9a7b0670e680c694f70f5bf12081b41bc
X-GitHub-Login: wuyoli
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
