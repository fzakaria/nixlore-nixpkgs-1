From: "Indy Ray" <arelius@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] rocmPackages: Fixing broken predicate for tensile.
Date: Fri, 16 Feb 2024 02:06:05 +0000
Message-ID: <289187.patch.4b24fb9de7ee@nixpkgs.nixlore.dev>
In-Reply-To: <289187@nixpkgs.nixlore.dev>
References: <289187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289187/commits/4b24fb9de7eea25b895b67e54c51cb2f77537906
X-GitHub-Login: ScatteredRay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/tensile/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/6/tensile/default.nix b/pkgs/development/rocm-modules/6/tensile/default.nix
index 76a73db49e4d..af33fd789e84 100644
--- a/pkgs/development/rocm-modules/6/tensile/default.nix
+++ b/pkgs/development/rocm-modules/6/tensile/default.nix
@@ -60,6 +60,6 @@ buildPythonPackage rec {
     license = with licenses; [ mit ];
     maintainers = teams.rocm.members;
     platforms = platforms.linux;
-    broken = versions.minor version != versions.minor stdenv.cc.version || versionAtLeast version "6.0.0";
+    broken = versions.minor version != versions.minor stdenv.cc.version || versionAtLeast version "7.0.0";
   };
 }
