From: "kraanzu" <kraanzu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] fix: use pyproject.toml specified version for textual (for https://github.com/kraanzu/dooit/issues/189)
Date: Wed, 25 Sep 2024 03:55:19 +0000
Message-ID: <344344.patch.3e37e16f7486@nixpkgs.nixlore.dev>
In-Reply-To: <344344@nixpkgs.nixlore.dev>
References: <344344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344344/commits/3e37e16f7486605f8a560a0e6068c4b0c9502a70
X-GitHub-Login: kraanzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dooit/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dooit/package.nix b/pkgs/by-name/do/dooit/package.nix
index b55e7481e559..62dffcad0cdf 100644
--- a/pkgs/by-name/do/dooit/package.nix
+++ b/pkgs/by-name/do/dooit/package.nix
@@ -33,7 +33,14 @@ python3.pkgs.buildPythonApplication rec {
     pyperclip
     python-dateutil
     pyyaml
-    textual
+    (python3.pkgs.textual.overrideAttrs (oldAttrs: rec {
+      version = "0.47.0";
+      src = python3.pkgs.fetchPypi {
+        pname = "textual";
+        version = "0.47.0";
+        sha256 = "sha256-YTkSBBqoc55O9yi7KYttAPK/4/5SisZLwMzAb0/2VuA=";
+      };
+    }))
     tzlocal
   ];
 
