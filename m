From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.botorch: require big-parallel system feature
Date: Fri, 02 Aug 2024 21:22:58 +0000
Message-ID: <331857.patch.62a8e3308ecc@nixpkgs.nixlore.dev>
In-Reply-To: <331857@nixpkgs.nixlore.dev>
References: <331857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331857/commits/62a8e3308ecc8658b3876a1d11b0973133bf3286
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test phase for this package is very CPU intensive and prone to
getting stuck when it has to compete for resources.
---
 pkgs/development/python-modules/botorch/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/botorch/default.nix b/pkgs/development/python-modules/botorch/default.nix
index 5a26f8f18151..7a860437c1b8 100644
--- a/pkgs/development/python-modules/botorch/default.nix
+++ b/pkgs/development/python-modules/botorch/default.nix
@@ -62,6 +62,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "botorch" ];
 
+  # needs lots of undisturbed CPU time or prone to getting stuck
+  requiredSystemFeatures = [ "big-parallel" ];
+
   meta = with lib; {
     changelog = "https://github.com/pytorch/botorch/blob/${src.rev}/CHANGELOG.md";
     description = "Bayesian Optimization in PyTorch";
