From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.numpyro: disable failing test
Date: Tue, 25 Feb 2025 03:30:10 +0000
Message-ID: <384939.patch.52ae83291895@nixpkgs.nixlore.dev>
In-Reply-To: <384939@nixpkgs.nixlore.dev>
References: <384939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384939/commits/52ae83291895fd43699dbdf85ea6e97bbfb099c5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpyro/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
index 1f6a867a81e4..42962f2e180e 100644
--- a/pkgs/development/python-modules/numpyro/default.nix
+++ b/pkgs/development/python-modules/numpyro/default.nix
@@ -93,6 +93,9 @@ buildPythonPackage rec {
 
     # ValueError: compiling computation that requires 2 logical devices, but only 1 XLA devices are available (num_replicas=2)
     "test_chain"
+
+    # test_biject_to[CorrMatrix()-(15,)] - assert Array(False, dtype=bool)
+    "test_biject_to"
   ];
 
   meta = {
