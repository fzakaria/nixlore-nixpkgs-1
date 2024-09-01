From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.matrix-nio: 0.24.0 -> 0.25.0
Date: Sun, 01 Sep 2024 19:10:58 +0000
Message-ID: <338874.patch.3b9271352c8f@nixpkgs.nixlore.dev>
In-Reply-To: <338874@nixpkgs.nixlore.dev>
References: <338874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338874/commits/3b9271352c8fbef68a9ad46d8e6d2489b39d4e86
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/poljar/matrix-nio/compare/0.24.0...0.25.0

Changelog: https://github.com/poljar/matrix-nio/blob/0.25.0/CHANGELOG.md
---
 .../matrix-nio/allow-tests-without-olm.patch  | 20 +++++++++----------
 .../python-modules/matrix-nio/default.nix     |  9 +++++----
 2 files changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/matrix-nio/allow-tests-without-olm.patch b/pkgs/development/python-modules/matrix-nio/allow-tests-without-olm.patch
index f8ae4015a3f9..392f163e4be9 100644
--- a/pkgs/development/python-modules/matrix-nio/allow-tests-without-olm.patch
+++ b/pkgs/development/python-modules/matrix-nio/allow-tests-without-olm.patch
@@ -1,26 +1,26 @@
 diff --git a/tests/async_client_test.py b/tests/async_client_test.py
-index 846c854a32..3a66af2baa 100644
+index b0f7a5a..2494fc6 100644
 --- a/tests/async_client_test.py
 +++ b/tests/async_client_test.py
-@@ -129,7 +129,10 @@
+@@ -140,7 +140,10 @@ from nio.api import (
+     ThreadInclusion,
  )
- from nio.api import EventFormat, ResizingMethod, RoomPreset, RoomVisibility
  from nio.client.async_client import connect_wrapper, on_request_chunk_sent
 -from nio.crypto import OlmDevice, Session, decrypt_attachment
 +try:
 +    from nio.crypto import OlmDevice, Session, decrypt_attachment
 +except ImportError:
 +    pass
+ from nio.responses import PublicRoom, PublicRoomsResponse
  
- TEST_ROOM_ID = "!testroom:example.org"
- 
+ BASE_URL_V1 = f"https://example.org{MATRIX_API_PATH_V1}"
 diff --git a/tests/conftest.py b/tests/conftest.py
-index ae37ca1169..e5f791a31e 100644
+index 0c67ee0..6b77e02 100644
 --- a/tests/conftest.py
 +++ b/tests/conftest.py
-@@ -9,11 +9,17 @@
-     async_client_pair,
+@@ -10,11 +10,17 @@ from conftest_async import (  # noqa: F401
      async_client_pair_same_user,
+     unauthed_async_client,
  )
 -from olm import Account
 +try:
@@ -40,10 +40,10 @@ index ae37ca1169..e5f791a31e 100644
  ALICE_ID = "@alice:example.org"
  ALICE_DEVICE_ID = "JLAFKJWSCS"
 diff --git a/tests/helpers.py b/tests/helpers.py
-index 63445b605a..05096d1dc3 100644
+index 63445b6..05096d1 100644
 --- a/tests/helpers.py
 +++ b/tests/helpers.py
-@@ -26,8 +26,11 @@
+@@ -26,8 +26,11 @@ from hyperframe.frame import (
      WindowUpdateFrame,
  )
  
diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
index 2ddbc6bb58a3..537a80408c66 100644
--- a/pkgs/development/python-modules/matrix-nio/default.nix
+++ b/pkgs/development/python-modules/matrix-nio/default.nix
@@ -44,14 +44,14 @@
 
 buildPythonPackage rec {
   pname = "matrix-nio";
-  version = "0.24.0";
-  format = "pyproject";
+  version = "0.25.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "poljar";
     repo = "matrix-nio";
-    rev = version;
-    hash = "sha256-XlswVHLvKOi1qr+I7Mbm4IBjn1DG7glgDsNY48NA5Ew=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-wk1UjnazBdK4BCWXRG5Bn9Rasrk+yy3qqideS8tEAk8=";
   };
 
   patches = [
@@ -82,6 +82,7 @@ buildPythonPackage rec {
   };
 
   pythonRelaxDeps = [
+    "aiofiles"
     "aiohttp-socks" # Pending matrix-nio/matrix-nio#516
   ];
 
