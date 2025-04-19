From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python3Packages.flask-limiter: fix building with latest rich
Date: Sat, 19 Apr 2025 17:01:34 +0000
Message-ID: <400125.patch.a8bdfafcdff0@nixpkgs.nixlore.dev>
In-Reply-To: <400125@nixpkgs.nixlore.dev>
References: <400125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400125/commits/a8bdfafcdff0c94933a10781d03ae6c701e3b2d2
X-GitHub-Login: khabdrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/flask-limiter/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/flask-limiter/default.nix b/pkgs/development/python-modules/flask-limiter/default.nix
index 85a977d01eb0..e86cddce2f5d 100644
--- a/pkgs/development/python-modules/flask-limiter/default.nix
+++ b/pkgs/development/python-modules/flask-limiter/default.nix
@@ -3,6 +3,7 @@
   asgiref,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   flask,
   hiro,
   limits,
@@ -33,6 +34,14 @@ buildPythonPackage rec {
     hash = "sha256-3GFbLQExd4c3Cyr7UDX/zOAfedOluXMwCbBhOgoKfn0=";
   };
 
+  patches = [
+    # permit use of rich < 15 -- remove when updating past 3.12
+    (fetchpatch {
+      url = "https://github.com/alisaifee/flask-limiter/commit/008a5c89f249e18e5375f16d79efc3ac518e9bcc.patch";
+      hash = "sha256-dvTPVnuPs7xCRfUBBA1bgeWGuevFUZ+Kgl9MBHdgfKU=";
+    })
+  ];
+
   postPatch = ''
     # flask-restful is unmaintained and breaks regularly, don't depend on it
     substituteInPlace tests/test_views.py \
