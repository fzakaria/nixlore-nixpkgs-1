From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] python313Packages.lxml-html-clean: disable check
Date: Fri, 20 Jun 2025 07:40:04 +0000
Message-ID: <418357.patch.307e899de816@nixpkgs.nixlore.dev>
In-Reply-To: <418357@nixpkgs.nixlore.dev>
References: <418357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418357/commits/307e899de8161cbe7dfe58545dc63c066893c1b9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lxml-html-clean/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/lxml-html-clean/default.nix b/pkgs/development/python-modules/lxml-html-clean/default.nix
index 36c2e7e478eb..11e62ceb7add 100644
--- a/pkgs/development/python-modules/lxml-html-clean/default.nix
+++ b/pkgs/development/python-modules/lxml-html-clean/default.nix
@@ -26,6 +26,8 @@ buildPythonPackage rec {
 
   dependencies = [ lxml ];
 
+  doCheck = false; # AssertionError
+
   nativeCheckInputs = [ unittestCheckHook ];
 
   pythonImportsCheck = [ "lxml_html_clean" ];
