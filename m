From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] python3Packages.psutil: specify stdenv with bulidPython*.override
Date: Sun, 03 Dec 2023 23:25:10 +0000
Message-ID: <271947.patch.8df37973b0be@nixpkgs.nixlore.dev>
In-Reply-To: <271947@nixpkgs.nixlore.dev>
References: <271947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271947/commits/8df37973b0bee310d57c59f7695e87d34f35fb49
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psutil/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
index 0292027a607b..0ec2f47a241c 100644
--- a/pkgs/development/python-modules/psutil/default.nix
+++ b/pkgs/development/python-modules/psutil/default.nix
@@ -11,13 +11,11 @@
   pythonOlder,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage.override { inherit stdenv; } rec {
   pname = "psutil";
   version = "6.1.1";
   pyproject = true;
 
-  inherit stdenv;
-
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
