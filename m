From: "seb314" <sebastian.bachem@tum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.piep: enable for python3
Date: Tue, 06 Feb 2024 19:54:47 +0000
Message-ID: <286797.patch.beff24587832@nixpkgs.nixlore.dev>
In-Reply-To: <286797@nixpkgs.nixlore.dev>
References: <286797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286797/commits/beff245878325f7013320dfc11b5a2af27523880
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This re-enables the piep package for python3, as piep v0.10.0 (the
current version) works fine with python3.

The `disabled = isPy3k` line had been added for an earlier version of piep.

Here, I chose not to remove the `disabled = ...` line, but to change to
condition to `!isPy3k`, because
https://github.com/timbertson/piep/commit/a5594a4e6a163d1ac3f7f95e1146bf4d8372344d
and
https://github.com/timbertson/piep/blob/9c032f593bbcb977b3b6048081bfa482dfe9a148/piep/main.py#L1
seem to indicate that piep no longer works with python2.
---
 pkgs/development/python-modules/piep/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/piep/default.nix b/pkgs/development/python-modules/piep/default.nix
index 0825380a925b..ec3a9f5ec53c 100644
--- a/pkgs/development/python-modules/piep/default.nix
+++ b/pkgs/development/python-modules/piep/default.nix
@@ -10,7 +10,7 @@ buildPythonPackage rec {
   version = "0.10.0";
   format = "setuptools";
   pname = "piep";
-  disabled = isPy3k;
+  disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
