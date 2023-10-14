From: "Paul Scarrone" <paul@scarrone.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-sam-cli: from 1.90 -> 1.98
Date: Sat, 14 Oct 2023 17:36:09 +0000
Message-ID: <261098.patch.9d657b446daf@nixpkgs.nixlore.dev>
In-Reply-To: <261098@nixpkgs.nixlore.dev>
References: <261098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261098/commits/9d657b446dafc84cbb37bbc3e4f8d85cc8644617
X-GitHub-Login: ninjapanzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to a bug in sam-cli below 1.98 `sam init` will fail due to template architecture.
---
 pkgs/development/tools/aws-sam-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
index 311e44051d62..f44639efd704 100644
--- a/pkgs/development/tools/aws-sam-cli/default.nix
+++ b/pkgs/development/tools/aws-sam-cli/default.nix
@@ -6,11 +6,11 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "aws-sam-cli";
-  version = "1.90.0";
+  version = "1.98.0";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-JXUfc37O6cTTOCTTtWE05m+GR4iDyBsmRPyXoTRxFmo=";
+    hash = "sha256-T7Tywkzrf7htXbJccUzLxfQPp6Kk9mQgI5ZlPOOmOX4=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
