From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] python312Packages.dissect-shellitem: disable Windows-specific tests
Date: Mon, 18 Nov 2024 19:38:15 +0000
Message-ID: <357064.patch.b172e87e42ea@nixpkgs.nixlore.dev>
In-Reply-To: <357064@nixpkgs.nixlore.dev>
References: <357064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357064/commits/b172e87e42ea304cb70d7f50e8dda053c5b65cef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dissect-shellitem/default.nix         | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dissect-shellitem/default.nix b/pkgs/development/python-modules/dissect-shellitem/default.nix
index e8fbec0f8b13..5f7afb14b9d3 100644
--- a/pkgs/development/python-modules/dissect-shellitem/default.nix
+++ b/pkgs/development/python-modules/dissect-shellitem/default.nix
@@ -38,12 +38,19 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "dissect.shellitem" ];
 
+  disabledTests = [
+    # Windows-specific tests
+    "test_xp_remote_lnk_file"
+    "test_xp_remote_lnk_dir"
+    "test_win7_local_lnk_dir"
+  ];
+
   meta = with lib; {
     description = "Dissect module implementing a parser for the Shellitem structures";
-    mainProgram = "parse-lnk";
     homepage = "https://github.com/fox-it/dissect.shellitem";
     changelog = "https://github.com/fox-it/dissect.shellitem/releases/tag/${version}";
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "parse-lnk";
   };
 }
