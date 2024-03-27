From: "Aly Raffauf" <alyraffauf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] backblaze-b2: override pytest version to 7
Date: Wed, 27 Mar 2024 03:40:23 +0000
Message-ID: <299394.patch.4acf996fb26f@nixpkgs.nixlore.dev>
In-Reply-To: <299394@nixpkgs.nixlore.dev>
References: <299394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299394/commits/4acf996fb26f68d6b662b449fe98faedc1b24039
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/backblaze-b2/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
index d35faae4838f..3ed49c05bec9 100644
--- a/pkgs/development/tools/backblaze-b2/default.nix
+++ b/pkgs/development/tools/backblaze-b2/default.nix
@@ -46,7 +46,9 @@ python3Packages.buildPythonApplication rec {
     backoff
     more-itertools
     pexpect
-    pytestCheckHook
+
+    # backblaze-b2 requires pytest 7 to complete tests.
+    (pytestCheckHook.override { pytest = pytest_7; })
   ];
 
   preCheck = ''
@@ -60,10 +62,6 @@ python3Packages.buildPythonApplication rec {
 
     # fixed by https://github.com/Backblaze/B2_Command_Line_Tool/pull/915
     "TestRmConsoleTool"
-
-    "TestConsoleTool"
-    "TestNonUTF8TerminalSupport"
-    "TestVersionConsoleTool"
   ];
 
   disabledTestPaths = [
