From: "Murli Tawari" <kraanzu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/by-name/do/dooit/package.nix
Date: Wed, 25 Sep 2024 03:55:21 +0000
Message-ID: <344344.patch.a8a59fea26aa@nixpkgs.nixlore.dev>
In-Reply-To: <344344@nixpkgs.nixlore.dev>
References: <344344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344344/commits/a8a59fea26aa3cb9b01d6fdb23c82e5c685a1f73
X-GitHub-Login: kraanzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/do/dooit/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/do/dooit/package.nix b/pkgs/by-name/do/dooit/package.nix
index f46d17b22703..3e5704fa8fbd 100644
--- a/pkgs/by-name/do/dooit/package.nix
+++ b/pkgs/by-name/do/dooit/package.nix
@@ -34,12 +34,13 @@ python3.pkgs.buildPythonApplication rec {
     pyperclip
     python-dateutil
     pyyaml
-    (python3.pkgs.textual.overrideAttrs (oldAttrs: rec {
+    (textual.overridePythonAttrs (oldAttrs: {
       version = "0.47.0";
-      src = fetchPypi {
-        pname = "textual";
-        version = "0.47.0";
-        sha256 = "sha256-YTkSBBqoc55O9yi7KYttAPK/4/5SisZLwMzAb0/2VuA=";
+      src = fetchFromGitHub {
+        owner = "Textualize";
+        repo = "textual";
+        rev = "refs/tags/v0.47.0";
+        hash = "sha256-Q3f+Uu+t7rhkifvL6hl6upUsogIvUSki2YOf1NFnXPw=";
       };
     }))
     tzlocal
