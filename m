From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pywal16: add optional-dependencies
Date: Thu, 28 Nov 2024 06:18:50 +0000
Message-ID: <359741.patch.9f4747e9d0ec@nixpkgs.nixlore.dev>
In-Reply-To: <359741@nixpkgs.nixlore.dev>
References: <359741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359741/commits/9f4747e9d0ec8f808c07bab6f3f3fd197b6ae1a5
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pywal16/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/py/pywal16/package.nix b/pkgs/by-name/py/pywal16/package.nix
index 211a9229fb34..466475af7006 100644
--- a/pkgs/by-name/py/pywal16/package.nix
+++ b/pkgs/by-name/py/pywal16/package.nix
@@ -37,6 +37,19 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonImportsCheck = [ "pywal" ];
 
+  optional-dependencies = with python3.pkgs; {
+    colorthief = [ colorthief ];
+    colorz = [ colorz ];
+    fast-colorthief = [ fast-colorthief ];
+    haishoku = [ haishoku ];
+    all = [
+      colorthief
+      colorz
+      ast-colorthief
+      haishoku
+    ];
+  };
+
   meta = {
     description = "16 colors fork of pywal";
     homepage = "https://github.com/eylles/pywal16";
