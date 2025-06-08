From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch: fix cpu compilation on darwin
Date: Sun, 08 Jun 2025 12:44:43 +0000
Message-ID: <415008.patch.df95f33d2e3d@nixpkgs.nixlore.dev>
In-Reply-To: <415008@nixpkgs.nixlore.dev>
References: <415008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415008/commits/df95f33d2e3dca74a4069b2b43af39542150ef09
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/source/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 46f0e7c1697a..57e2fc08b805 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -619,7 +619,7 @@ buildPythonPackage rec {
     hypothesis
     ninja
     psutil
-  ];
+  ] ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
 
   checkPhase =
     with lib.versions;
