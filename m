From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytubefix: disable more network tests
Date: Thu, 20 Feb 2025 21:49:11 +0000
Message-ID: <383762.patch.9f126e20a9b0@nixpkgs.nixlore.dev>
In-Reply-To: <383762@nixpkgs.nixlore.dev>
References: <383762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383762/commits/9f126e20a9b01ffbc50c3e7c1d628122d2eff443
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update brought some more tests that require a network connection.
Disable them as well.

Fixes the build of pytubefix and tandoor-recipes.
---
 pkgs/development/python-modules/pytubefix/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pytubefix/default.nix b/pkgs/development/python-modules/pytubefix/default.nix
index db6bd6f1471d..e0623ff435db 100644
--- a/pkgs/development/python-modules/pytubefix/default.nix
+++ b/pkgs/development/python-modules/pytubefix/default.nix
@@ -24,10 +24,12 @@ buildPythonPackage rec {
 
   disabledTestPaths = [
     # require network access
+    "tests/contrib/test_playlist.py"
     "tests/test_captions.py"
     "tests/test_cli.py"
     "tests/test_exceptions.py"
     "tests/test_extract.py"
+    "tests/test_helpers.py"
     "tests/test_main.py"
     "tests/test_query.py"
     "tests/test_streams.py"
