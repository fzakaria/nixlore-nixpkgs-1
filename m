From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/74] tl-optional, tl-expected: run their real Catch2-based test suites
Date: Fri, 30 May 2025 07:00:23 +0000
Message-ID: <412266.patch.132256870041@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/1322568700412e6728595f25e19bc3da313a07bf
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both gate a *_BUILD_TESTS option on BUILD_TESTING, which nixpkgs'
cmake setup-hook forces off whenever doCheck is unset - that's why
these built fine offline despite upstream defaulting the option on
for a standalone build. FETCHCONTENT_SOURCE_DIR_CATCH2 (pointed at
nixpkgs' own catch2.src) avoids the otherwise-unconditional network
fetch for Catch2 at configure time.

tl-optional: 15/15 tests pass. tl-expected: 1/1 (aggregated) test
passes.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/tl/tl-expected/package.nix | 9 +++++++++
 pkgs/by-name/tl/tl-optional/package.nix | 9 +++++++++
 2 files changed, 18 insertions(+)

diff --git a/pkgs/by-name/tl/tl-expected/package.nix b/pkgs/by-name/tl/tl-expected/package.nix
index 08fbe63a05f0..3d8f0d479891 100644
--- a/pkgs/by-name/tl/tl-expected/package.nix
+++ b/pkgs/by-name/tl/tl-expected/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  catch2,
   nix-update-script,
 }:
 
@@ -23,6 +24,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "EXPECTED_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    # avoid FetchContent reaching out to the network for Catch2 at configure time
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CATCH2" "${catch2.src}")
+  ];
+
+  doCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
diff --git a/pkgs/by-name/tl/tl-optional/package.nix b/pkgs/by-name/tl/tl-optional/package.nix
index 05a002148ccf..5c439baa9092 100644
--- a/pkgs/by-name/tl/tl-optional/package.nix
+++ b/pkgs/by-name/tl/tl-optional/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  catch2,
   nix-update-script,
 }:
 
@@ -23,6 +24,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "OPTIONAL_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    # avoid FetchContent reaching out to the network for Catch2 at configure time
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CATCH2" "${catch2.src}")
+  ];
+
+  doCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
