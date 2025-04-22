From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpb: limit number of OpenMP cores in checkPhase
Date: Tue, 22 Apr 2025 12:51:47 +0000
Message-ID: <400839.patch.9d723f5674b5@nixpkgs.nixlore.dev>
In-Reply-To: <400839@nixpkgs.nixlore.dev>
References: <400839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400839/commits/9d723f5674b53e40736ea860364606bd8ddb7136
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpb/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mp/mpb/package.nix b/pkgs/by-name/mp/mpb/package.nix
index 4d09844c386e..8f9bd6ee639e 100644
--- a/pkgs/by-name/mp/mpb/package.nix
+++ b/pkgs/by-name/mp/mpb/package.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  preCheck = "export OMP_NUM_THREADS=2";
+
   meta = {
     description = "MIT Photonic-Bands: computation of photonic band structures in periodic media";
     homepage = "https://mpb.readthedocs.io/en/latest/";
