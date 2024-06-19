From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] netdata: 1.44.3 -> 1.45.3
Date: Wed, 19 Jun 2024 20:06:27 +0000
Message-ID: <298641.c2179395533@nixpkgs.nixlore.dev>
In-Reply-To: <298641@nixpkgs.nixlore.dev>
References: <298641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298641#issuecomment-2179395533
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error:
```
- Checking for module 'libipmimonitoring'
--   No package 'libipmimonitoring' found
CMake Error at /nix/store/rx7cp0slp68fdkgfq7wb6i2sinkn6xr4-cmake-3.29.2/share/cmake-3.29/Modules/FindPkgConfig.cmake:634 (message):
  The following required packages were not found:

   - libipmimonitoring

Call Stack (most recent call first):
  /nix/store/rx7cp0slp68fdkgfq7wb6i2sinkn6xr4-cmake-3.29.2/share/cmake-3.29/Modules/FindPkgConfig.cmake:862 (_pkg_check_modules_internal)
  CMakeLists.txt:1727 (pkg_check_modules)


-- Configuring incomplete, errors occurred!
```
Patch:
```diff
diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index 7fae2c9c8247..617f40f2bca8 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -149,6 +149,7 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "ENABLE_ACLK" withCloud)
     (lib.cmakeBool "ENABLE_DASHBOARD_V2" withCloudUi)
     (lib.cmakeBool "ENABLE_DBENGINE" withDBengine)
+    (lib.cmakeBool "ENABLE_PLUGIN_FREEIPMI" withIpmi)
     (lib.cmakeBool "ENABLE_PLUGIN_SYSTEMD_JOURNAL" withSystemdJournal)
     (lib.cmakeBool "ENABLE_PLUGIN_NETWORK_VIEWER" withNetworkViewer)
     (lib.cmakeBool "ENABLE_PLUGIN_EBPF" withEbpf)

```
