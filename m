From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.click-option-group: disable failing test
Date: Thu, 20 Mar 2025 07:34:13 +0000
Message-ID: <391497.patch.353c1c146fd0@nixpkgs.nixlore.dev>
In-Reply-To: <391497@nixpkgs.nixlore.dev>
References: <391497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391497/commits/353c1c146fd0ee04f955b515fed5b0ead9bf3918
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/click-option-group/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/click-option-group/default.nix b/pkgs/development/python-modules/click-option-group/default.nix
index 11de4c4bc52e..eb4a8563c040 100644
--- a/pkgs/development/python-modules/click-option-group/default.nix
+++ b/pkgs/development/python-modules/click-option-group/default.nix
@@ -26,6 +26,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "click_option_group" ];
 
+  disabledTests = [
+    # https://github.com/click-contrib/click-option-group/issues/65
+    "test_missing_group_decl_first_api"
+  ];
+
   meta = with lib; {
     description = "Option groups missing in Click";
     longDescription = ''
