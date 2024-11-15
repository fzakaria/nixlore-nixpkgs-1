From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.slack-bolt: 1.20.1 -> 1.21.2
Date: Fri, 15 Nov 2024 10:07:21 +0000
Message-ID: <356128.patch.98a9f147e1dc@nixpkgs.nixlore.dev>
In-Reply-To: <356128@nixpkgs.nixlore.dev>
References: <356128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356128/commits/98a9f147e1dc312f373f271c1af4494a94ed2be6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/slackapi/bolt-python/compare/refs/tags/v1.20.1...v1.21.2

Changelog: https://github.com/slackapi/bolt-python/releases/tag/v1.21.2
---
 .../python-modules/slack-bolt/default.nix     | 20 +++++--------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/slack-bolt/default.nix b/pkgs/development/python-modules/slack-bolt/default.nix
index 9b533254b46f..55b844655944 100644
--- a/pkgs/development/python-modules/slack-bolt/default.nix
+++ b/pkgs/development/python-modules/slack-bolt/default.nix
@@ -10,7 +10,6 @@
   falcon,
   fastapi,
   fetchFromGitHub,
-  fetchpatch,
   flask,
   flask-sockets,
   gunicorn,
@@ -33,32 +32,23 @@
 
 buildPythonPackage rec {
   pname = "slack-bolt";
-  version = "1.20.1";
+  version = "1.21.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "slackapi";
     repo = "bolt-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-wDiRQ44ei59I8/2JXv2j9VQFthdyS7sSEZLS7trhdp0=";
+    hash = "sha256-4zEg60f3wtLnzrZU4mZMJmF6hO0EiHDTx6iw4WDsx0U=";
   };
 
   postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "pytest-runner==5.2" ""
+    substituteInPlace pyproject.toml \
+      --replace-fail '"pytest-runner==5.2",' ""
   '';
 
-  patches = [
-    # moto >=5 support, https://github.com/slackapi/bolt-python/pull/1046
-    (fetchpatch {
-      name = "moto-support.patch";
-      url = "https://github.com/slackapi/bolt-python/commit/69c2015ef49773de111f184dca9668aefac9e7c0.patch";
-      hash = "sha256-KW7KPeOqanV4n1UOv4DCadplJsqsPY+ju4ry0IvUqpA=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [ slack-sdk ];
