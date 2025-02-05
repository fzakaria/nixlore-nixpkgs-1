From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.timing-asgi: fix build
Date: Wed, 05 Feb 2025 08:17:59 +0000
Message-ID: <379530.patch.48c44abb50a5@nixpkgs.nixlore.dev>
In-Reply-To: <379530@nixpkgs.nixlore.dev>
References: <379530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379530/commits/48c44abb50a518e22fdebde042acc9bb2511a5bf
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/timing-asgi/default.nix        | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/timing-asgi/default.nix b/pkgs/development/python-modules/timing-asgi/default.nix
index e08bea2534fa..00729718e9e6 100644
--- a/pkgs/development/python-modules/timing-asgi/default.nix
+++ b/pkgs/development/python-modules/timing-asgi/default.nix
@@ -18,10 +18,15 @@ buildPythonPackage rec {
     hash = "sha256-oEDesmy9t2m51Zd6Zg87qoYbfbDnejfrbjyBkZ3hF58=";
   };
 
+  # The current pyproject.toml content is not compatible with poetry-core==2.0
   postPatch = ''
     substituteInPlace pyproject.toml \
-    --replace-fail poetry.masonry.api poetry.core.masonry.api \
-    --replace-fail "poetry>=" "poetry-core>="
+      --replace-fail "[tool.poetry]" "[project]" \
+      --replace-fail \
+        '"Steinn Eldjárn Sigurðarson <steinnes@gmail.com>"' \
+        '{ name = "Steinn Eldjárn Sigurðarson", email = "steinnes@gmail.com" },' \
+      --replace-fail poetry.masonry.api poetry.core.masonry.api \
+      --replace-fail "poetry>=" "poetry-core>="
   '';
 
   build-system = [ poetry-core ];
@@ -37,10 +42,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  meta = with lib; {
+  meta = {
     description = "ASGI middleware to emit timing metrics with something like statsd";
     homepage = "https://pypi.org/project/timing-asgi";
-    license = licenses.mit;
-    maintainers = with maintainers; [ GaetanLepage ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
   };
 }
