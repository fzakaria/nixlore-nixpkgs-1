From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weblate: relax celery and rapidfuzz constraints
Date: Wed, 16 Apr 2025 01:38:55 +0000
Message-ID: <399034.patch.14f6f2f2c0ab@nixpkgs.nixlore.dev>
In-Reply-To: <399034@nixpkgs.nixlore.dev>
References: <399034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399034/commits/14f6f2f2c0ab5325793cd73e4ff89d992995e833
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weblate/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 6eceade528b3..b669fdfb9f93 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -152,6 +152,11 @@ python.pkgs.buildPythonApplication rec {
     postgres = with python.pkgs; [ psycopg ];
   };
 
+  pythonRelaxDeps = [
+    "celery"
+    "rapidfuzz"
+  ];
+
   # We don't just use wrapGAppsNoGuiHook because we need to expose GI_TYPELIB_PATH
   GI_TYPELIB_PATH = lib.makeSearchPathOutput "out" "lib/girepository-1.0" [
     pango
