From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mapproxy: fix dependencies
Date: Sun, 01 Sep 2024 04:45:32 +0000
Message-ID: <338741.patch.ab77074b9616@nixpkgs.nixlore.dev>
In-Reply-To: <338741@nixpkgs.nixlore.dev>
References: <338741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338741/commits/ab77074b9616d3f93cef4745c99156953a2b077f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapproxy/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mapproxy/package.nix b/pkgs/by-name/ma/mapproxy/package.nix
index f3d01c508577..77b16300a5c6 100644
--- a/pkgs/by-name/ma/mapproxy/package.nix
+++ b/pkgs/by-name/ma/mapproxy/package.nix
@@ -15,8 +15,11 @@ buildPythonApplication rec {
   prePatch = ''
     substituteInPlace mapproxy/util/ext/serving.py --replace "args = [sys.executable] + sys.argv" "args = sys.argv"
   '';
-  propagatedBuildInputs = [
+
+  dependencies = [
     boto3 # needed for caches service
+    future
+    jsonschema
     pillow
     pyyaml
     pyproj
@@ -24,6 +27,7 @@ buildPythonApplication rec {
     gdal
     lxml
     setuptools
+    werkzeug
   ];
   # Tests are disabled:
   # 1) Dependency list is huge.
