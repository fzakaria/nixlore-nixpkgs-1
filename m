From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "python2/mk-python-derivation: disable catchConflictsHook"
Date: Wed, 15 Nov 2023 13:48:23 +0000
Message-ID: <267669.patch.d9327a53de76@nixpkgs.nixlore.dev>
In-Reply-To: <267669@nixpkgs.nixlore.dev>
References: <267669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267669/commits/d9327a53de76fe34739ce9eda3cc01240fe7321a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 397a8fd06bd576cae7f1fae71dbfd9fbce30dc66.

The hook now uses the old implementation based on the deprecated
pkg_resources library provided by setuptools again.
---
 .../interpreters/python/python2/mk-python-derivation.nix       | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
index 6d51b51b215d..1a6f9c784cf6 100644
--- a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
@@ -57,8 +57,7 @@
 # Raise an error if two packages are installed with the same name
 # TODO: For cross we probably need a different PYTHONPATH, or not
 # add the runtime deps until after buildPhase.
-# FIXME: disabled for Python 2 because broken
-, catchConflicts ? false
+, catchConflicts ? (python.stdenv.hostPlatform == python.stdenv.buildPlatform)
 
 # Additional arguments to pass to the makeWrapper function, which wraps
 # generated binaries.
