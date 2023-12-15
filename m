From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kea: return to merged runtime directory; preserve runtime directories
Date: Fri, 15 Dec 2023 15:26:50 +0000
Message-ID: <274460.c1858060361@nixpkgs.nixlore.dev>
In-Reply-To: <274460@nixpkgs.nixlore.dev>
References: <274460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274460#issuecomment-1858060361
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/kea.nix b/nixos/modules/services/monitoring/prometheus/exporters/kea.nix
index ed33c72f644f..d6d811e11bff 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/kea.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/kea.nix
@@ -42,6 +42,15 @@ in {
         # Need AF_UNIX to collect data
         "AF_UNIX"
       ];
+      ReadWritePaths = [
+        "/run/kea"
+      ];
+      AmbientCapabilities = [
+        "CAP_DAC_READ_SEARCH"
+      ];
+      CapabilityBoundingSet = [
+        "CAP_DAC_READ_SEARCH"
+      ];
     };
   };
 }
```

Even when bypassing filesystem permissions the exporter gets `FileNotFoundError`.

Even though the test right before it claimed that the file now exists.

```
vm-test-run-prometheus-kea-exporter> kea: waiting for file '/run/kea/dhcp4.sock'
vm-test-run-prometheus-kea-exporter> (finished: waiting for file '/run/kea/dhcp4.sock', in 0.01 seconds)
```

And even though kea claims to listen on just that path.

```
vm-test-run-prometheus-kea-exporter> kea # [    5.980950] kea-dhcp4[930]: 2023-12-15 15:24:34.850 INFO  [kea-dhcp4.commands/930.140490168950848] COMMAND_ACCEPTOR_START Starting to accept connections via unix domain socket bound to /run/kea/dhcp4.sock
```

I'm clueless.
