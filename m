From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.beautifulsoup4: disable failing tests
Date: Sat, 31 May 2025 18:22:14 +0000
Message-ID: <412733.patch.822d1000d521@nixpkgs.nixlore.dev>
In-Reply-To: <412733@nixpkgs.nixlore.dev>
References: <412733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412733/commits/822d1000d521d140056d931cba80783aa2946c3a
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken in #396195, no new upstream release that is fixing these issues yet.
---
 .../development/python-modules/beautifulsoup4/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/beautifulsoup4/default.nix b/pkgs/development/python-modules/beautifulsoup4/default.nix
index 9c6875178742..26e61ac2257f 100644
--- a/pkgs/development/python-modules/beautifulsoup4/default.nix
+++ b/pkgs/development/python-modules/beautifulsoup4/default.nix
@@ -68,6 +68,14 @@ buildPythonPackage rec {
     pytestCheckHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
+  disabledTests = [
+    # these tests fail with libxml 2.14.3
+    # https://bugs.launchpad.net/beautifulsoup/+bug/2112242
+    "test_real_xhtml_document"
+    "test_processing_instruction"
+    "test_out_of_range_entity"
+  ];
+
   pythonImportsCheck = [ "bs4" ];
 
   passthru.tests = {
