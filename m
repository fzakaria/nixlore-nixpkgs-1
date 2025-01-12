From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python312Packages.flask-seasurf: 1.1.1 -> 2.0.0
Date: Sun, 12 Jan 2025 05:11:42 +0000
Message-ID: <373118.patch.b81c2b71d391@nixpkgs.nixlore.dev>
In-Reply-To: <373118@nixpkgs.nixlore.dev>
References: <373118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373118/commits/b81c2b71d391214255f5f2609cbd689127886219
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/maxcountryman/flask-seasurf/compare/1.1.1...2.0.0
---
 .../python-modules/flask-seasurf/default.nix    | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/flask-seasurf/default.nix b/pkgs/development/python-modules/flask-seasurf/default.nix
index 4ea3134fefa8..aec0b17c4737 100644
--- a/pkgs/development/python-modules/flask-seasurf/default.nix
+++ b/pkgs/development/python-modules/flask-seasurf/default.nix
@@ -11,29 +11,16 @@
 
 buildPythonPackage rec {
   pname = "flask-seasurf";
-  version = "1.1.1";
+  version = "2.0.0";
   disabled = !isPy3k;
 
   src = fetchFromGitHub {
     owner = "maxcountryman";
     repo = "flask-seasurf";
     rev = version;
-    hash = "sha256-L/ZUEqqHmsyXG5eShcITII36ttwQlZN5GBngo+GcCdw=";
+    hash = "sha256-ajQiDizNaF0em9CVeaHEuJEeSaYraJh9YgvhvBPTIsk=";
   };
 
-  patches = [
-    # Remove usage of deprecated flask._app_ctx_stack
-    (fetchpatch {
-      url = "https://github.com/maxcountryman/flask-seasurf/commit/9039764a4e44aeb1acb6ae7747deb438bee0826b.patch";
-      hash = "sha256-bVYzJN6MXzH3fNMknd2bh+04JlPJRkU0cLcWv+Rigqc=";
-    })
-    ./0001-Fix-with-new-dependency-versions.patch
-  ];
-
-  postPatch = ''
-    # Disable some tests, pytest is not supported
-    sed -i "s#\(\(test_header_set_on_post\|test_https_good_referer\|test_https_referer_check_disabled\)(self):\)#\1\n        return#g" test_seasurf.py
-  '';
 
   propagatedBuildInputs = [ flask ];
 
