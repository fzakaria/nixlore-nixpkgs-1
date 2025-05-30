From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/74] libevents: run its real googletest suite, fully offline
Date: Fri, 30 May 2025 07:00:17 +0000
Message-ID: <412266.patch.b62dd42b97ee@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/b62dd42b97ee5b417647f9eb463705c8906bbb2b
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ENABLE_TESTING was explicitly off. Flip it on and wire up what's
actually needed to run the suite in the sandbox: a FETCHCONTENT_SOURCE_DIR_GOOGLETEST
override pointing at nixpkgs' own gtest.src (no network), BUILD_GMOCK/INSTALL_GTEST
off (gtest's own install() rules were leaking headers/libs/.pc files
into $out otherwise), python3+jinja2 for the generated-header check
script, and ctestFlags pointing ctest at tests/ since enable_testing()
is only called inside tests/CMakeLists.txt, not the project root (no
top-level CTestTestfile.cmake otherwise).

5/5 tests pass.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/li/libevents/package.nix | 33 ++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libevents/package.nix b/pkgs/by-name/li/libevents/package.nix
index 833dbd403e85..10eafe52288f 100644
--- a/pkgs/by-name/li/libevents/package.nix
+++ b/pkgs/by-name/li/libevents/package.nix
@@ -3,6 +3,9 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  ctestCheckHook,
+  gtest,
+  python3,
   nix-update-script,
 }:
 
@@ -28,10 +31,38 @@ stdenv.mkDerivation (finalAttrs: {
   # expected to vendor the checkout directly). TODO: Upstream.
   patches = [ ./install-generated-header.patch ];
 
-  cmakeFlags = [ (lib.cmakeBool "ENABLE_TESTING" false) ];
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_TESTING" true)
+    # Tests FetchContent-fetch googletest; point that at gtest's own source
+    # instead of hitting the network.
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GOOGLETEST" "${gtest.src}")
+    # googletest's own CMakeLists.txt would otherwise build and install gmock
+    # and install gtest itself straight into our output.
+    (lib.cmakeBool "BUILD_GMOCK" false)
+    (lib.cmakeBool "INSTALL_GTEST" false)
+  ];
 
   nativeBuildInputs = [ cmake ];
 
+  # python3 is also needed unconditionally during the normal build, not just
+  # checkPhase: ENABLE_TESTING above makes the test executables (which the
+  # generated events header is a dependency of) part of the default build
+  # target. doCheck = true below merges this into nativeBuildInputs too.
+  nativeCheckInputs = [
+    ctestCheckHook
+    (python3.withPackages (ps: [ ps.jinja2 ]))
+  ];
+
+  # enable_testing() is only called in tests/CMakeLists.txt, not at the top
+  # level, so there's no top-level CTestTestfile.cmake for a plain `ctest` to
+  # find the tests through.
+  ctestFlags = [
+    "--test-dir"
+    "tests"
+  ];
+
+  doCheck = true;
+
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
