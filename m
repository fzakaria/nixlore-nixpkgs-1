From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/25] Avoid top-level `with ...;` in pkgs/tools/typesetting/rfc-bibtex/default.nix
Date: Tue, 26 Mar 2024 19:01:07 +0000
Message-ID: <299278.patch.600f91809462@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/600f9180946233cf68f1fb1054415a134df9582a
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/rfc-bibtex/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/rfc-bibtex/default.nix b/pkgs/tools/typesetting/rfc-bibtex/default.nix
index d9bed6946697..fdec4afd1114 100644
--- a/pkgs/tools/typesetting/rfc-bibtex/default.nix
+++ b/pkgs/tools/typesetting/rfc-bibtex/default.nix
@@ -3,7 +3,16 @@
 , python3
 }:
 
-with python3.pkgs; buildPythonApplication rec {
+let
+  inherit (python3.pkgs)
+    buildPythonApplication
+    pytestCheckHook
+    setuptools
+    vcrpy
+    ;
+in
+
+buildPythonApplication rec {
   pname = "rfc-bibtex";
   version = "0.3.2";
   format = "setuptools";
