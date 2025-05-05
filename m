From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dropbox: fix eval warning
Date: Mon, 05 May 2025 10:22:12 +0000
Message-ID: <404331.patch.2d3db9e81ccc@nixpkgs.nixlore.dev>
In-Reply-To: <404331@nixpkgs.nixlore.dev>
References: <404331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404331/commits/2d3db9e81cccbf727b839240440c9c23c182c508
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dropbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dropbox/default.nix b/pkgs/development/python-modules/dropbox/default.nix
index 59eb019d66a4..58b2cb4310a3 100644
--- a/pkgs/development/python-modules/dropbox/default.nix
+++ b/pkgs/development/python-modules/dropbox/default.nix
@@ -49,7 +49,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "'pytest-runner==5.2.0'," ""
+      --replace-fail "'pytest-runner==5.2.0'," ""
   '';
 
   pythonImportsCheck = [ "dropbox" ];
