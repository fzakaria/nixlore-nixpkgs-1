From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] redisModules.redistimeseries: init at 1.10.10
Date: Fri, 22 Dec 2023 18:16:45 +0000
Message-ID: <276096.patch.bddb7b2ad318@nixpkgs.nixlore.dev>
In-Reply-To: <276096@nixpkgs.nixlore.dev>
References: <276096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276096/commits/bddb7b2ad3189933155ff760c7c5d76a294ae68d
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/redis/default.nix          |  2 +
 pkgs/servers/nosql/redis/modules/default.nix  |  3 +
 .../nosql/redis/modules/redistimeseries.nix   | 63 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 70 insertions(+)
 create mode 100644 pkgs/servers/nosql/redis/modules/default.nix
 create mode 100644 pkgs/servers/nosql/redis/modules/redistimeseries.nix

diff --git a/pkgs/servers/nosql/redis/default.nix b/pkgs/servers/nosql/redis/default.nix
index 923de9126b5f..1ffb4af8a9b5 100644
--- a/pkgs/servers/nosql/redis/default.nix
+++ b/pkgs/servers/nosql/redis/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchurl, fetchpatch, lua, jemalloc, pkg-config, nixosTests
 , tcl, which, ps, getconf
+, callPackage
 , withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd, systemd
 # dependency ordering is broken at the moment when building with openssl
 , tlsSupport ? !stdenv.hostPlatform.isStatic, openssl
@@ -85,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru.tests.redis = nixosTests.redis;
+  passthru.modules = callPackage ./modules {};
 
   meta = with lib; {
     homepage = "https://redis.io";
diff --git a/pkgs/servers/nosql/redis/modules/default.nix b/pkgs/servers/nosql/redis/modules/default.nix
new file mode 100644
index 000000000000..b90b8f62d008
--- /dev/null
+++ b/pkgs/servers/nosql/redis/modules/default.nix
@@ -0,0 +1,3 @@
+{ callPackage }: {
+  redistimeseries = callPackage ./redistimeseries.nix {};
+}
diff --git a/pkgs/servers/nosql/redis/modules/redistimeseries.nix b/pkgs/servers/nosql/redis/modules/redistimeseries.nix
new file mode 100644
index 000000000000..edb8b982d806
--- /dev/null
+++ b/pkgs/servers/nosql/redis/modules/redistimeseries.nix
@@ -0,0 +1,63 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoconf
+, automake
+, cmake
+, libtool
+, openssl
+, pkg-config
+, python3
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "RedisTimeSeries";
+  version = "1.10.10";
+
+  src = fetchFromGitHub {
+    owner = "RedisTimeSeries";
+    repo = "RedisTimeSeries";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-XarGPmHvht4MUxLHMr0Dm+cCQLABC205xMeGyRI5ZW8=";
+  };
+
+  # Neuter getpy3 setup script as it tries too hard to be clever.
+  postPatch = ''
+    sed -i '2i exit 0' deps/readies/bin/getpy3
+    patchShebangs deps/readies/bin
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib"
+    cp bin/*/*.so "$out/lib"
+
+    runHook postInstall
+  '';
+
+  strictDeps = true;
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    cmake
+    libtool
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  meta = with lib; {
+    description = "Time Series data structure for Redis";
+    homepage = "https://redis.io/docs/data-types/timeseries";
+    license = [ licenses.rsal2 licenses.sspl ];
+    maintainers = teams.deshaw.members;
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 37a6bfb96058..d889bb2be116 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26982,6 +26982,8 @@ with pkgs;
 
   redis = callPackage ../servers/nosql/redis { };
 
+  redisModules = recurseIntoAttrs redis.modules;
+
   redli = callPackage ../tools/networking/redli { };
 
   redstore = callPackage ../servers/http/redstore { };
