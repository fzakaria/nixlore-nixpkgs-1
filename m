From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] scipopt-ug: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 09:08:26 +0000
Message-ID: <601206.patch.da6cd59f94ed@nixpkgs.nixlore.dev>
In-Reply-To: <601206@nixpkgs.nixlore.dev>
References: <601206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601206/commits/da6cd59f94ed2365aa953e093c1d39fb61004b7f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-ug/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sc/scipopt-ug/package.nix b/pkgs/by-name/sc/scipopt-ug/package.nix
index 28c0b668b0db..d86a5882c54c 100644
--- a/pkgs/by-name/sc/scipopt-ug/package.nix
+++ b/pkgs/by-name/sc/scipopt-ug/package.nix
@@ -24,8 +24,12 @@ stdenv.mkDerivation rec {
 
   sourceRoot = "${src.name}/ug";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
+    mpi # mpicc and mpicxx for FindMPI
   ];
 
   buildInputs = [
