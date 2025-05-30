From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/74] px4-gpsdrivers, valijson, mavlink-c-library-v2, xz-embedded: point TODO comments at the real open PRs
Date: Fri, 30 May 2025 07:00:30 +0000
Message-ID: <412266.patch.2cf8cba86bea@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/2cf8cba86bea1c1183401d86136783a2edd33a9b
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All four fixes now have real PRs open upstream (PX4/PX4-GPSDrivers#249,
tristanpenman/valijson#258, ArduPilot/pymavlink#1322,
tukaani-project/xz-embedded#4) - link them instead of "TODO: Upstream"
or a vague "pushed to a fork, not yet merged".

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/ma/mavlink-c-library-v2/package.nix | 8 ++++----
 pkgs/by-name/px/px4-gpsdrivers/package.nix       | 3 ++-
 pkgs/by-name/va/valijson/package.nix             | 3 ++-
 pkgs/by-name/xz/xz-embedded/package.nix          | 3 ++-
 4 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ma/mavlink-c-library-v2/package.nix b/pkgs/by-name/ma/mavlink-c-library-v2/package.nix
index ea173b457557..b59733dd757e 100644
--- a/pkgs/by-name/ma/mavlink-c-library-v2/package.nix
+++ b/pkgs/by-name/ma/mavlink-c-library-v2/package.nix
@@ -27,10 +27,10 @@
 # dialect, right alongside its message headers - cmake-build.patch supplies
 # the missing test driver and a real MAVLINK_ASSERT, so these checks
 # actually run, one dialect at a time (the "all" meta-dialect is skipped:
-# its generated testsuite.h has an upstream mavgen bug, independently found,
-# fixed, and pushed to a fork this session but not yet merged - see the
-# patch - and every message it contains is already covered via its 18
-# constituent dialects).
+# its generated testsuite.h has an upstream mavgen bug - see the patch -
+# and every message it contains is already covered via its 18 constituent
+# dialects). Upstream PR for the mavgen bug:
+# https://github.com/ArduPilot/pymavlink/pull/1322
 stdenv.mkDerivation (finalAttrs: {
   pname = "mavlink-c-library-v2";
   version = "0-unstable-2026-10-28";
diff --git a/pkgs/by-name/px/px4-gpsdrivers/package.nix b/pkgs/by-name/px/px4-gpsdrivers/package.nix
index d80392fbcd0a..dea168a98918 100644
--- a/pkgs/by-name/px/px4-gpsdrivers/package.nix
+++ b/pkgs/by-name/px/px4-gpsdrivers/package.nix
@@ -26,7 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
   # original CMakeLists.txt) and a portable default `definitions.h`/struct
   # set (mirroring PX4-Autopilot's
   # msg/{SensorGnss,SatelliteInfo,SensorGnssRelative,SensorGnssRf,SensorGnssSpectrum}.msg)
-  # so this can be a standalone, linkable library. TODO: Upstream.
+  # so this can be a standalone, linkable library. Upstream PR:
+  # https://github.com/PX4/PX4-GPSDrivers/pull/249
   patches = [
     ./build-overhaul.patch
   ];
diff --git a/pkgs/by-name/va/valijson/package.nix b/pkgs/by-name/va/valijson/package.nix
index f04f33a13f81..385efdfe8b2a 100644
--- a/pkgs/by-name/va/valijson/package.nix
+++ b/pkgs/by-name/va/valijson/package.nix
@@ -44,7 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
     # QtJsonAdapter's isInteger()/getInteger() use QJsonValue::toInt()
     # (32-bit), so integral values outside int32 range (e.g. a uint32 CRC)
     # either fail "type": "integer" schema checks or get silently truncated.
-    # Still present upstream as of this release. TODO: Upstream.
+    # Still present upstream as of this release. Upstream PR:
+    # https://github.com/tristanpenman/valijson/pull/258
     ./qtjson-adapter-int64.patch
     # test_suite otherwise builds jsoncpp/yaml-cpp/json11 from vendored
     # submodule sources and vendors its own gtest/nlohmann-json/rapidjson via
diff --git a/pkgs/by-name/xz/xz-embedded/package.nix b/pkgs/by-name/xz/xz-embedded/package.nix
index 601dcbd39a2f..2a67efccc5b6 100644
--- a/pkgs/by-name/xz/xz-embedded/package.nix
+++ b/pkgs/by-name/xz/xz-embedded/package.nix
@@ -19,7 +19,8 @@
 # generated once out of band by the reference xz-utils compressor, embedded
 # and decoded through the exact vendored decoder this package compiles,
 # then compared byte-for-byte against the known-good plaintext it was
-# produced from.
+# produced from. Upstream PR (a more general-purpose version of this same
+# build+test addition): https://github.com/tukaani-project/xz-embedded/pull/4
 stdenv.mkDerivation (finalAttrs: {
   pname = "xz-embedded";
   version = "2024.12.30";
