From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.miniupnpc: fix build
Date: Tue, 15 Apr 2025 21:06:28 +0000
Message-ID: <398982.patch.f6aa9a630b98@nixpkgs.nixlore.dev>
In-Reply-To: <398982@nixpkgs.nixlore.dev>
References: <398982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398982/commits/f6aa9a630b98f41aeb634d00144a9d1823097dcb
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/miniupnpc/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/python-modules/miniupnpc/default.nix b/pkgs/development/python-modules/miniupnpc/default.nix
index 0e03da32789a..699fb76ac767 100644
--- a/pkgs/development/python-modules/miniupnpc/default.nix
+++ b/pkgs/development/python-modules/miniupnpc/default.nix
@@ -3,7 +3,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch,
   setuptools,
   cctools,
   which,
@@ -19,15 +18,6 @@ buildPythonPackage rec {
     hash = "sha256-XCHRKwUEm1Amoth0ekzYCwe5rmG4mLXcZiSXzHsbmTU=";
   };
 
-  patches = [
-    # TODO: remove this patch when updating to the next release
-    (fetchpatch {
-      url = "https://github.com/miniupnp/miniupnp/commit/f79ae6738d10af633844dcf3ecd9c587e8f9508d.patch";
-      stripLen = 1;
-      hash = "sha256-g+D9Cw5knTy5a7M0wAQkw8MZ6iZR8RQUT6A0WAc6Q5U=";
-    })
-  ];
-
   build-system = [
     setuptools
   ];
