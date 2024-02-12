From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "python312Packages.pip: avoid pbr dependency through sphinxcontrib-apidoc"
Date: Mon, 12 Feb 2024 19:30:02 +0000
Message-ID: <288364.patch.e1c94f69a45c@nixpkgs.nixlore.dev>
In-Reply-To: <288364@nixpkgs.nixlore.dev>
References: <288364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288364/commits/e1c94f69a45cda2939f6398a180c20303d52e11c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5ab2285f3bc6a1fd2c55cd0a4019f67f6f827a17.
---
 pkgs/development/python-modules/pip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index 2c8c2fe1b0f9..f597887ddd2c 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage rec {
     wheel
 
     # docs
-    (sphinx.override { sphinxcontrib-apidoc = null; }) # avoid pbr dependency pn 3.12, remove once the situtation around that is improved
+    sphinx
   ];
 
   outputs = [
