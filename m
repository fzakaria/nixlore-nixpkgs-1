From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python312Packages.certbot-dns-route53: ignore DeprecationWarning
Date: Fri, 06 Dec 2024 10:22:48 +0000
Message-ID: <362363.patch.0df80aa21954@nixpkgs.nixlore.dev>
In-Reply-To: <362363@nixpkgs.nixlore.dev>
References: <362363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362363/commits/0df80aa2195428ab39136918f517ba5e45a1b967
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4992f62249954cb5e70666251b75f77645c94882)
---
 .../python-modules/certbot-dns-route53/default.nix         | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/certbot-dns-route53/default.nix b/pkgs/development/python-modules/certbot-dns-route53/default.nix
index 798631b0c79e..3d6a28bed781 100644
--- a/pkgs/development/python-modules/certbot-dns-route53/default.nix
+++ b/pkgs/development/python-modules/certbot-dns-route53/default.nix
@@ -14,6 +14,8 @@ buildPythonPackage rec {
   inherit (certbot) src version;
   disabled = pythonOlder "3.6";
 
+  sourceRoot = "${src.name}/certbot-dns-route53";
+
   propagatedBuildInputs = [
     acme
     boto3
@@ -26,11 +28,10 @@ buildPythonPackage rec {
     "-o cache_dir=$(mktemp -d)"
 
     # Monitor https://github.com/certbot/certbot/issues/9606 for a solution
-    "-W 'ignore:pkg_resources is deprecated as an API:DeprecationWarning'"
+    "-W"
+    "ignore::DeprecationWarning"
   ];
 
-  sourceRoot = "${src.name}/certbot-dns-route53";
-
   meta = certbot.meta // {
     description = "Route53 DNS Authenticator plugin for Certbot";
   };
