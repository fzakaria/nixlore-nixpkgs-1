From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python311Packages.python-docs-theme: disable on unsupported Python releases
Date: Sat, 04 Nov 2023 03:44:03 +0000
Message-ID: <265377.patch.99102ce18531@nixpkgs.nixlore.dev>
In-Reply-To: <265377@nixpkgs.nixlore.dev>
References: <265377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265377/commits/99102ce18531832aa54223be7a09023c09c8cf95
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-docs-theme/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/python-docs-theme/default.nix b/pkgs/development/python-modules/python-docs-theme/default.nix
index 86b858ecd30a..464697c35bfa 100644
--- a/pkgs/development/python-modules/python-docs-theme/default.nix
+++ b/pkgs/development/python-modules/python-docs-theme/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , flit-core
+, pythonOlder
 , sphinx
 }:
 
@@ -10,6 +11,8 @@ buildPythonPackage rec {
   version = "2023.9";
   pyproject = true;
 
+  disabled = pythonOlder "3.8";
+
   src = fetchFromGitHub {
     owner = "python";
     repo = "python-docs-theme";
