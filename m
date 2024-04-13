From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electrum: fix check without qt
Date: Sat, 13 Apr 2024 22:46:06 +0000
Message-ID: <303916.patch.910a369fe7c5@nixpkgs.nixlore.dev>
In-Reply-To: <303916@nixpkgs.nixlore.dev>
References: <303916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303916/commits/910a369fe7c5c3bac3f200a230f9ea032895fbcd
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index 33233d472357..0197aa8e1c30 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -73,6 +73,9 @@ python3.pkgs.buildPythonApplication rec {
     lib.optionals enableQt [
       pyqt6
     ];
+  disabledTestPaths = lib.optionals (!enableQt) [
+    "tests/test_qml_types.py"
+  ];
 
   postPatch =
     if enableQt then
