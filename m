From: "Rutger" <rutgerdj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pgsql-tools: add dependency on libxcrypt to hopefully fix aarch64-linux build
Date: Tue, 01 Jul 2025 06:42:01 +0000
Message-ID: <421399.patch.6533b5488ea7@nixpkgs.nixlore.dev>
In-Reply-To: <421399@nixpkgs.nixlore.dev>
References: <421399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421399/commits/6533b5488ea70c955f8c2a21f5c69cf4661ebd16
X-GitHub-Login: Rutgerdj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgsql-tools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pg/pgsql-tools/package.nix b/pkgs/by-name/pg/pgsql-tools/package.nix
index de2fdca20bd3..75e873c3cd69 100644
--- a/pkgs/by-name/pg/pgsql-tools/package.nix
+++ b/pkgs/by-name/pg/pgsql-tools/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   autoPatchelfHook,
+  libxcrypt,
 }:
 
 stdenv.mkDerivation rec {
@@ -30,6 +31,7 @@ stdenv.mkDerivation rec {
     };
 
   nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [ libxcrypt ];
 
   installPhase = ''
     mkdir -p $out/bin
