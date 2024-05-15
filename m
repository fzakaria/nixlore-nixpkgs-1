From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/k3s: fix data corruption on shutdown
Date: Wed, 15 May 2024 15:08:32 +0000
Message-ID: <311971.patch.9d8bf352fcbd@nixpkgs.nixlore.dev>
In-Reply-To: <311971@nixpkgs.nixlore.dev>
References: <311971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311971/commits/9d8bf352fcbd1c4ca4826b0479441a4f7a42bfc0
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #255783
---
 .../modules/services/cluster/k3s/default.nix  | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
index 4d18d378d794..b16a4bde016c 100644
--- a/nixos/modules/services/cluster/k3s/default.nix
+++ b/nixos/modules/services/cluster/k3s/default.nix
@@ -190,5 +190,25 @@ in
         );
       };
     };
+
+    # K3s doesn't stop containers when service is stopped.
+    # On host shutdown, containers are still running and needs to be stopped for avoiding data corruption.
+    systemd.services.killall-k3s = {
+      # "killall-k3s" is used as service name, because naming `k3s-*` introduces a loop at `k3s-killall.sh`, delaying shutdown.
+      description = "Executes k3s-killall.sh on shutdown";
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "oneshot";
+        User = "root";
+        # RemainAfterExit=true is required when ExecStart is missing because systemd won't
+        # attempt to run ExecStop if it thinks that the service is not running.
+        # RemainAfterExit=true causes systemd to believe that the service is running,
+        # thereby causing it to run ExecStop at shutdown.
+        RemainAfterExit = "yes";
+        Restart = "no";
+        # Shutdown order is the reverse of startup order. Hence the script has to be placed in ExecStop.
+        ExecStop = "${pkgs.k3s}/bin/k3s-killall.sh";
+      };
+    };
   };
 }
