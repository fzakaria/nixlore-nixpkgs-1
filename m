From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/25] Avoid top-level `with ...;` in pkgs/tools/package-management/poetry2conda/default.nix
Date: Tue, 26 Mar 2024 19:01:10 +0000
Message-ID: <299278.patch.76f2c8f92d66@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/76f2c8f92d663048299c91f827542871182177d2
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/poetry2conda/default.nix   | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/poetry2conda/default.nix b/pkgs/tools/package-management/poetry2conda/default.nix
index 7aa821d678ac..3cfc136f54ca 100644
--- a/pkgs/tools/package-management/poetry2conda/default.nix
+++ b/pkgs/tools/package-management/poetry2conda/default.nix
@@ -4,7 +4,20 @@
 , python3
 }:
 
-with python3.pkgs; buildPythonApplication rec {
+let
+  inherit (python3.pkgs)
+    buildPythonApplication
+    poetry2conda
+    poetry-core
+    poetry-semver
+    pytestCheckHook
+    pytest-mock
+    pyyaml
+    toml
+    ;
+in
+
+buildPythonApplication rec {
   pname = "poetry2conda";
   version = "0.3.0";
 
