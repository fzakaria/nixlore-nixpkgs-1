From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.caldav: remove outdated substituteInPlace
Date: Sat, 16 Dec 2023 03:45:22 +0000
Message-ID: <274603.patch.7335c8ce07c0@nixpkgs.nixlore.dev>
In-Reply-To: <274603@nixpkgs.nixlore.dev>
References: <274603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274603/commits/7335c8ce07c0a56e8e73be9d89a7b8edc9b5e831
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/python-caldav/caldav/commit/1abfac52725c5d79d5d954f4c3b8e61381604e3b
https://github.com/python-caldav/caldav/commit/63603d91a092e2deac8919459f8c06ccd5f88187

This is also safe to do since it does not test xandikos or radicale by default
if they are not available

https://github.com/python-caldav/caldav/blob/f7e00211d6230c4c2ec84645ebce6f1140394fb7/tests/conf.py#L49
---
 pkgs/development/python-modules/caldav/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
index d577264a4880..634db13ce180 100644
--- a/pkgs/development/python-modules/caldav/default.nix
+++ b/pkgs/development/python-modules/caldav/default.nix
@@ -45,13 +45,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  # xandikos and radicale are only optional test dependencies, not available for python3
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace xandikos "" \
-      --replace radicale ""
-  '';
-
   pythonImportsCheck = [ "caldav" ];
 
   meta = with lib; {
