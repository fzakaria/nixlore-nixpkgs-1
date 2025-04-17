From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mpi4py: fix tests in darwin sandbox
Date: Thu, 17 Apr 2025 12:21:58 +0000
Message-ID: <399454.patch.0341e0026a80@nixpkgs.nixlore.dev>
In-Reply-To: <399454@nixpkgs.nixlore.dev>
References: <399454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399454/commits/0341e0026a803349173cfc3cfc219ef9082eb45d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mpi4py/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index 5e1eecd4421a..2c10c4c99447 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -49,6 +49,8 @@ buildPythonPackage rec {
     "demo/futures/test_futures.py"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   passthru = {
     inherit mpi;
   };
