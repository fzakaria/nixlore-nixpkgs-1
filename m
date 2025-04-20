From: "Jacob Birkett" <jacob@birkett.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services: thinkfan: run with realtime priority
Date: Sun, 20 Apr 2025 07:13:24 +0000
Message-ID: <400282.patch.a9e351e6b9fb@nixpkgs.nixlore.dev>
In-Reply-To: <400282@nixpkgs.nixlore.dev>
References: <400282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400282/commits/a9e351e6b9fb6406292094f84cb3a1c07124ccd4
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/thinkfan.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/thinkfan.nix b/nixos/modules/services/hardware/thinkfan.nix
index 33f1ae422b2d..ca4d91ff56a1 100644
--- a/nixos/modules/services/hardware/thinkfan.nix
+++ b/nixos/modules/services/hardware/thinkfan.nix
@@ -291,10 +291,17 @@ in
       );
       thinkfan.serviceConfig = {
         Restart = "on-failure";
-        RestartSec = "30s";
+        RestartSec = "2s"; # slow restart is a problem if not exit cleanly
 
         # Hardening
         PrivateNetwork = true;
+
+        # Run this process with near-realtime priority.
+        # <https://github.com/vmatare/thinkfan/pull/198>
+        CPUSchedulingPolicy = "fifo";
+        CPUSchedulingPriority = 20; # high, but not the highest
+        OOMScoreAdjust = -1000; # never kill this unit if out of memory
+        MemorySwapMax = 0; # never swap
       };
 
       # must be added manually, see issue #81138
