From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/25] Avoid top-level `with ...;` in pkgs/tools/misc/wlc/default.nix
Date: Tue, 26 Mar 2024 19:01:16 +0000
Message-ID: <299278.patch.72662113ad16@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/72662113ad164d4d95106a992f46b6c95bf6fe78
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/wlc/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/wlc/default.nix b/pkgs/tools/misc/wlc/default.nix
index 648f05587d07..4013a73ff5b8 100644
--- a/pkgs/tools/misc/wlc/default.nix
+++ b/pkgs/tools/misc/wlc/default.nix
@@ -3,7 +3,18 @@
 , fetchPypi
 }:
 
-with python3.pkgs;
+let
+  inherit (python3.pkgs)
+    argcomplete
+    buildPythonPackage
+    pytestCheckHook
+    python-dateutil
+    pyxdg
+    requests
+    responses
+    twine
+    ;
+in
 
 buildPythonPackage rec {
   pname = "wlc";
