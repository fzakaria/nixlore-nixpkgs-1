From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] pythonPackages.snakemake-interface-common: Fix eval with allowAliases false
Date: Thu, 04 Jan 2024 21:01:15 +0000
Message-ID: <278777.patch.3e929146cf01@nixpkgs.nixlore.dev>
In-Reply-To: <278777@nixpkgs.nixlore.dev>
References: <278777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278777/commits/3e929146cf01b532ec68a2f73af22271effdc75d
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was broken since initialised in 9b2d4d2faa875d91f76d77a9193ff7a840f263e7
but not noticed due to https://github.com/NixOS/nixpkgs/pull/271123#discussion_r1442134594
---
 .../python-modules/snakemake-interface-common/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/snakemake-interface-common/default.nix b/pkgs/development/python-modules/snakemake-interface-common/default.nix
index d8a326112c33..bccad271d4a1 100644
--- a/pkgs/development/python-modules/snakemake-interface-common/default.nix
+++ b/pkgs/development/python-modules/snakemake-interface-common/default.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , poetry-core
 , argparse-dataclass
-, ConfigArgParse
+, configargparse
 }:
 
 buildPythonPackage rec {
@@ -24,7 +24,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     argparse-dataclass
-    ConfigArgParse
+    configargparse
   ];
 
   pythonImportsCheck = [ "snakemake_interface_common" ];
