From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] netdata: 1.44.3 -> 1.45.3
Date: Sat, 30 Mar 2024 12:51:13 +0000
Message-ID: <298641.c2028044334@nixpkgs.nixlore.dev>
In-Reply-To: <298641@nixpkgs.nixlore.dev>
References: <298641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298641#issuecomment-2028044334
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch:
```
diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index 0ed72b26d451..52ca2c11a2bd 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -150,6 +150,7 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "ENABLE_ACLK" withCloud)
     (lib.cmakeBool "ENABLE_DASHBOARD_V2" withCloudUi)
     (lib.cmakeBool "ENABLE_DBENGINE" withDBengine)
+    (lib.cmakeBool "ENABLE_PLUGIN_FREEIPMI" withIpmi)
     (lib.cmakeBool "ENABLE_PLUGIN_SYSTEMD_JOURNAL" withSystemdJournal)
     (lib.cmakeBool "ENABLE_PLUGIN_NETWORK_VIEWER" withNetworkViewer)
     (lib.cmakeBool "ENABLE_PLUGIN_EBPF" withEbpf)
```
Next error - web interface does not open:
```
File does not exist, or is not accessible: /nix/store/mijj1rzqqnhpws4y6abf8qa7rs3q1ihy-netdata-1.45.0/share/netdata/web/v2
```

By default, the page opens with `:19999/v2` instead of `:19999/v1`
