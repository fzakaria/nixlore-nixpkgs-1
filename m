From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python311Packages.stups-cli-support: migrate to pyproject
Date: Tue, 06 Aug 2024 22:02:54 +0000
Message-ID: <332842.patch.b35a3e59fbcf@nixpkgs.nixlore.dev>
In-Reply-To: <332842@nixpkgs.nixlore.dev>
References: <332842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332842/commits/b35a3e59fbcf169e26fae6793cf93e9605858b6b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stups-cli-support/default.nix           | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stups-cli-support/default.nix b/pkgs/development/python-modules/stups-cli-support/default.nix
index 8b67245cd568..7b37464a69be 100644
--- a/pkgs/development/python-modules/stups-cli-support/default.nix
+++ b/pkgs/development/python-modules/stups-cli-support/default.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
+  setuptools,
   clickclick,
   dnspython,
   requests,
@@ -12,7 +13,7 @@
 buildPythonPackage rec {
   pname = "stups-cli-support";
   version = "1.1.20";
-  format = "setuptools";
+  pyproject = true;
   disabled = !isPy3k;
 
   src = fetchFromGitHub {
@@ -22,7 +23,9 @@ buildPythonPackage rec {
     sha256 = "1r6g29gd009p87m8a6wv4rzx7f0564zdv67qz5xys4wsgvc95bx0";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     clickclick
     dnspython
     requests
