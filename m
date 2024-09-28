From: "Philipp Schuster" <phip1611@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine: set enableParallelBuilding true
Date: Sat, 28 Sep 2024 12:49:00 +0000
Message-ID: <345091.patch.b0cec2e9ab41@nixpkgs.nixlore.dev>
In-Reply-To: <345091@nixpkgs.nixlore.dev>
References: <345091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345091/commits/b0cec2e9ab4186439d482628b7f300028c7853f5
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `enableAll = true`, this reduces the build time by 50% on my 16 core
machine. 6s instead of 12s.
---
 pkgs/by-name/li/limine/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 7a891bcf107a..ea686fac52d5 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -72,6 +72,8 @@ stdenv.mkDerivation {
     "zerocallusedregs"
   ];
 
+  enableParallelBuilding = true;
+
   nativeBuildInputs =
     [
       llvmPackages.libllvm
