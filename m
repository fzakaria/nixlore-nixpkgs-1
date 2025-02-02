From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] runzip: enable tests
Date: Sun, 02 Feb 2025 12:46:28 +0000
Message-ID: <378802.patch.2d4d57fd4369@nixpkgs.nixlore.dev>
In-Reply-To: <378802@nixpkgs.nixlore.dev>
References: <378802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378802/commits/2d4d57fd436902d34cd8c573ab94b855bbc38ae3
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runzip/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ru/runzip/package.nix b/pkgs/by-name/ru/runzip/package.nix
index 453afa98fe94..fecd659c7563 100644
--- a/pkgs/by-name/ru/runzip/package.nix
+++ b/pkgs/by-name/ru/runzip/package.nix
@@ -24,11 +24,17 @@ stdenv.mkDerivation rec {
     sha256 = "0l5zbb5hswxczigvyal877j0aiq3fc01j3gv88bvy7ikyvw3lc07";
   };
 
+  postPatch = ''
+    patchShebangs tests/check-runzip.sh
+  '';
+
   env.NIX_CFLAGS_COMPILE = toString [
     "-Wno-error=implicit-int"
     "-Wno-error=incompatible-pointer-types"
   ];
 
+  doCheck = true;
+
   meta = {
     description = "Tool to convert filename encoding inside a ZIP archive";
     license = lib.licenses.bsd2;
