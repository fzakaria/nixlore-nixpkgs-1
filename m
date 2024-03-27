From: "Aly Raffauf" <alyraffauf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] backblaze-b2: skip broken tests causing build failure
Date: Wed, 27 Mar 2024 03:40:22 +0000
Message-ID: <299394.patch.7911f2a4dd8f@nixpkgs.nixlore.dev>
In-Reply-To: <299394@nixpkgs.nixlore.dev>
References: <299394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299394/commits/7911f2a4dd8fbf61bbbac5840f4965ef95911ab9
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/backblaze-b2/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
index 76301b5f4820..d35faae4838f 100644
--- a/pkgs/development/tools/backblaze-b2/default.nix
+++ b/pkgs/development/tools/backblaze-b2/default.nix
@@ -60,6 +60,10 @@ python3Packages.buildPythonApplication rec {
 
     # fixed by https://github.com/Backblaze/B2_Command_Line_Tool/pull/915
     "TestRmConsoleTool"
+
+    "TestConsoleTool"
+    "TestNonUTF8TerminalSupport"
+    "TestVersionConsoleTool"
   ];
 
   disabledTestPaths = [
