From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python312Packages.certbot-dns-route53: refactor
Date: Fri, 29 Nov 2024 10:20:52 +0000
Message-ID: <360097.patch.a37cb9a0e9c1@nixpkgs.nixlore.dev>
In-Reply-To: <360097@nixpkgs.nixlore.dev>
References: <360097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360097/commits/a37cb9a0e9c1d4a31af778a8a59855d49e20fcc0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 14a02190a3a6bf51016f928adc9ec6d98ab56c53)
---
 .../python-modules/certbot-dns-route53/default.nix         | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/certbot-dns-route53/default.nix b/pkgs/development/python-modules/certbot-dns-route53/default.nix
index 3d6a28bed781..01156dd0b799 100644
--- a/pkgs/development/python-modules/certbot-dns-route53/default.nix
+++ b/pkgs/development/python-modules/certbot-dns-route53/default.nix
@@ -5,18 +5,21 @@
   certbot,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "certbot-dns-route53";
-  format = "setuptools";
+  pyproject = true;
 
   inherit (certbot) src version;
   disabled = pythonOlder "3.6";
 
   sourceRoot = "${src.name}/certbot-dns-route53";
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     acme
     boto3
     certbot
