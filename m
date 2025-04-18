From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansible-compat: fix dependency specification
Date: Fri, 18 Apr 2025 13:16:14 +0000
Message-ID: <399743.patch.c01da45bf574@nixpkgs.nixlore.dev>
In-Reply-To: <399743@nixpkgs.nixlore.dev>
References: <399743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399743/commits/c01da45bf57407d0d13a80a13e70b3892183d909
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible-compat/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
index 4098fa11b845..8e112f540454 100644
--- a/pkgs/development/python-modules/ansible-compat/default.nix
+++ b/pkgs/development/python-modules/ansible-compat/default.nix
@@ -38,6 +38,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    ansible-core
     pyyaml
     subprocess-tee
   ];
@@ -49,7 +50,7 @@ buildPythonPackage rec {
   '';
 
   nativeCheckInputs = [
-    ansible-core
+    ansible-core # ansible-config
     flaky
     pytest-mock
     pytest-instafail
