From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pip: avoid pbr dependency through sphinxcontrib-apidoc
Date: Mon, 15 Jan 2024 13:31:45 +0000
Message-ID: <281135.patch.5ab2285f3bc6@nixpkgs.nixlore.dev>
In-Reply-To: <281135@nixpkgs.nixlore.dev>
References: <281135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281135/commits/5ab2285f3bc6a1fd2c55cd0a4019f67f6f827a17
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index f597887ddd2c..2c8c2fe1b0f9 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage rec {
     wheel
 
     # docs
-    sphinx
+    (sphinx.override { sphinxcontrib-apidoc = null; }) # avoid pbr dependency pn 3.12, remove once the situtation around that is improved
   ];
 
   outputs = [
