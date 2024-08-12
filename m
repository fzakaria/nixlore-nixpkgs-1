From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x265: apply darwin patch unconditionally
Date: Mon, 12 Aug 2024 21:54:27 +0000
Message-ID: <334246.patch.ddddc574a016@nixpkgs.nixlore.dev>
In-Reply-To: <334246@nixpkgs.nixlore.dev>
References: <334246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334246/commits/ddddc574a016f9d73ebdf4b238f3133e87025d55
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/x265/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
index 3d10538314f0..6eacb730a544 100644
--- a/pkgs/development/libraries/x265/default.nix
+++ b/pkgs/development/libraries/x265/default.nix
@@ -41,9 +41,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-ZjUx80HFOJ9GDXMOYuEKT8yjQoyiyhCWk4Z7xf4uKAc=";
   };
 
-  # TODO: apply patch unconditionally in staging. It's conditional to
-  # save rebuild on staging-next.
-  patches = lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [
+  patches = [
     ./darwin-__rdtsc.patch
   ];
 
