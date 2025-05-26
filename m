From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.drf-nested-routers: 0.93.4 -> 0.94.2
Date: Mon, 26 May 2025 23:41:09 +0000
Message-ID: <411260.patch.8b1088a52221@nixpkgs.nixlore.dev>
In-Reply-To: <411260@nixpkgs.nixlore.dev>
References: <411260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411260/commits/8b1088a522217fc83b157329a95e29ed5b16b8f0
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../drf-nested-routers/default.nix            | 21 ++-----------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/drf-nested-routers/default.nix b/pkgs/development/python-modules/drf-nested-routers/default.nix
index 3324361ca4f8..dc7049700e25 100644
--- a/pkgs/development/python-modules/drf-nested-routers/default.nix
+++ b/pkgs/development/python-modules/drf-nested-routers/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   django,
   djangorestframework,
   pytestCheckHook,
@@ -12,32 +11,16 @@
 
 buildPythonPackage rec {
   pname = "drf-nested-routers";
-  version = "0.93.4";
+  version = "0.94.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "alanjds";
     repo = "drf-nested-routers";
     tag = "v${version}";
-    hash = "sha256-qlXNDydoQJ9FZB6G7yV/pNmx3BEo+lvRqsfjrvlbdNY=";
+    hash = "sha256-ETRj14xoSv3fGXggg+P7651ZhbsEkxUaTO7ZPpKidRA=";
   };
 
-  patches = [
-    # django4 compatibility
-    (fetchpatch {
-      url = "https://github.com/alanjds/drf-nested-routers/commit/59764cc356f7f593422b26845a9dfac0ad196120.patch";
-      hash = "sha256-mq3vLHzQlGl2EReJ5mVVQMMcYgGIVt/T+qi1STtQ0aI=";
-    })
-    (fetchpatch {
-      url = "https://github.com/alanjds/drf-nested-routers/commit/723a5729dd2ffcb66fe315f229789ca454986fa4.patch";
-      hash = "sha256-UCbBjwlidqsJ9vEEWlGzfqqMOr0xuB2TAaUxHsLzFfU=";
-    })
-    (fetchpatch {
-      url = "https://github.com/alanjds/drf-nested-routers/commit/38e49eb73759bc7dcaaa9166169590f5315e1278.patch";
-      hash = "sha256-IW4BLhHHhXDUZqHaXg46qWoQ89pMXv0ZxKjOCTnDcI0=";
-    })
-  ];
-
   buildInputs = [ django ];
 
   propagatedBuildInputs = [ djangorestframework ];
