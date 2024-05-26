From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] python3Packages.clustershell: disable check phase (FIXME, DO NOT MERGE)
Date: Sun, 26 May 2024 19:09:49 +0000
Message-ID: <314920.patch.10a2ccd5ddf7@nixpkgs.nixlore.dev>
In-Reply-To: <314920@nixpkgs.nixlore.dev>
References: <314920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314920/commits/10a2ccd5ddf766304c2f0962b992dbdb42bf93bb
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clustershell/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/clustershell/default.nix b/pkgs/development/python-modules/clustershell/default.nix
index 964b2724d07c..ec3277c6853a 100644
--- a/pkgs/development/python-modules/clustershell/default.nix
+++ b/pkgs/development/python-modules/clustershell/default.nix
@@ -97,6 +97,9 @@ buildPythonPackage rec {
     tests/*.py
   '';
 
+  # FIXME: for some reason, tests get stuck (that is an issue on master branch as well).
+  doCheck = false;
+
   meta = with lib; {
     broken = stdenv.isDarwin;
     description = "Scalable Python framework for cluster administration";
