From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openturns: pick `lib` output from primesieve
Date: Sun, 05 May 2024 18:51:34 +0000
Message-ID: <309351.patch.19e0ed8128a4@nixpkgs.nixlore.dev>
In-Reply-To: <309351@nixpkgs.nixlore.dev>
References: <309351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309351/commits/19e0ed8128a41a29249a8a92a215a6367cd00949
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openturns/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openturns/package.nix b/pkgs/by-name/op/openturns/package.nix
index 97d72b1ed45b..2d03312479f7 100644
--- a/pkgs/by-name/op/openturns/package.nix
+++ b/pkgs/by-name/op/openturns/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     ceres-solver
     dlib
     hdf5
-    primesieve
+    (lib.getLib primesieve)
     pagmo2
     ipopt
   ] ++ lib.optionals enablePython [
