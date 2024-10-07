From: "Jack Wilsdon" <jack@wilsdon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.steam: init at 1.4.4
Date: Mon, 07 Oct 2024 22:38:02 +0000
Message-ID: <347186.patch.66c88b6bbeba@nixpkgs.nixlore.dev>
In-Reply-To: <347186@nixpkgs.nixlore.dev>
References: <347186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347186/commits/66c88b6bbeba4bde1ea292add74784ae9c326c95
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/steam/default.nix          | 90 +++++++++++++++++++
 .../python-modules/steam/fix-vcr-tests.patch  | 25 ++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 117 insertions(+)
 create mode 100644 pkgs/development/python-modules/steam/default.nix
 create mode 100644 pkgs/development/python-modules/steam/fix-vcr-tests.patch

diff --git a/pkgs/development/python-modules/steam/default.nix b/pkgs/development/python-modules/steam/default.nix
new file mode 100644
index 000000000000..dee336f10440
--- /dev/null
+++ b/pkgs/development/python-modules/steam/default.nix
@@ -0,0 +1,90 @@
+{
+  buildPythonPackage,
+  cachetools,
+  fetchFromGitHub,
+  fetchpatch,
+  gevent,
+  gevent-eventemitter,
+  lib,
+  mock,
+  pkgs,
+  protobuf,
+  pycryptodomex,
+  pytestCheckHook,
+  requests,
+  setuptools,
+  six,
+  stdenv,
+  vcrpy,
+  vdf,
+}:
+buildPythonPackage rec {
+  pname = "steam";
+  version = "1.4.4";
+
+  src = fetchFromGitHub {
+    owner = "ValvePython";
+    repo = "steam";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-OY04GsX3KMPvpsQl8sUurzFyJu+JKpES8B0iD6Z5uyw=";
+  };
+
+  patches = [
+    # Fixes upstream bug.
+    #
+    # https://github.com/ValvePython/steam/pull/437
+    (fetchpatch {
+      url = "https://github.com/ValvePython/steam/commit/783f023236b2686afbcd2ad124051dc51c20aff0.patch";
+      hash = "sha256-9p52Kjc1TWmFLMr7dMuU6n1MeVC8g0G6hYNgERbMoAM=";
+    })
+
+    # Fixes tests with latest vcrpy.
+    ./fix-vcr-tests.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail /bin/bash ${stdenv.shell} \
+      --replace-fail protoc3 protoc
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cachetools
+    pycryptodomex
+    requests
+    six
+    vdf
+  ];
+
+  optional-dependencies.client = [
+    gevent
+    gevent-eventemitter
+    protobuf
+  ];
+
+  nativeBuildInputs = [ pkgs.protobuf ];
+
+  # Regenerate protobuf bindings to make compatible with current protobuf
+  # version.
+  preBuild = ''
+    make pb_compile
+  '';
+
+  nativeCheckInputs = [
+    mock
+    pytestCheckHook
+    vcrpy
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
+
+  pythonImportsCheck = [ "steam" ];
+
+  meta = {
+    description = "Python package for interacting with Steam";
+    homepage = "https://github.com/ValvePython/steam";
+    changelog = "https://github.com/ValvePython/steam/blob/master/CHANGES.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jackwilsdon ];
+  };
+}
diff --git a/pkgs/development/python-modules/steam/fix-vcr-tests.patch b/pkgs/development/python-modules/steam/fix-vcr-tests.patch
new file mode 100644
index 000000000000..aa7b86eefe3d
--- /dev/null
+++ b/pkgs/development/python-modules/steam/fix-vcr-tests.patch
@@ -0,0 +1,25 @@
+diff --git a/tests/test_steamid.py b/tests/test_steamid.py
+index 269a2cf..f4fba3a 100644
+--- a/tests/test_steamid.py
++++ b/tests/test_steamid.py
+@@ -351,7 +351,7 @@ class steamid_functions(unittest.TestCase):
+                               mode='once',
+                               serializer='yaml',
+                               filter_query_parameters=['nocache'],
+-                              decode_compressed_response=False,
++                              decode_compressed_response=True,
+                               before_record_request=scrub_req,
+                               before_record_response=scrub_resp,
+                               ):
+diff --git a/tests/test_webapi.py b/tests/test_webapi.py
+index 82c70d0..c9d3ea6 100644
+--- a/tests/test_webapi.py
++++ b/tests/test_webapi.py
+@@ -27,6 +27,7 @@ test_vcr = vcr.VCR(
+     cassette_library_dir='vcr',
+     before_record_request=scrub_req,
+     before_record_response=scrub_resp,
++    decode_compressed_response=True,
+ )
+ 
+ class TCwebapi(unittest.TestCase):
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 14a66e3708d0..15f45f8f6606 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15172,6 +15172,8 @@ self: super: with self; {
 
   stdlibs = callPackage ../development/python-modules/stdlibs { };
 
+  steam = callPackage ../development/python-modules/steam { };
+
   steamodd = callPackage ../development/python-modules/steamodd { };
 
   steamship = callPackage ../development/python-modules/steamship { };
