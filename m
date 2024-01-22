From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/33] nixos/tests: fix flakiness in mediamtx
Date: Mon, 22 Jan 2024 05:30:23 +0000
Message-ID: <282795.patch.ae6c49ab3f41@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/ae6c49ab3f41bc320f317ec888d13a273539dff0
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our running hypothesis for why this was broken is that the service
transitioned active -> failed/inactive, wait_for_unit caught it in that
state, and then it said "inactive, no pending jobs".

The fix to this is to use RestartMode=direct, which will keep the unit
active while the restart is in progress.
---
 nixos/tests/mediamtx.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/mediamtx.nix b/nixos/tests/mediamtx.nix
index 8cacd02631d9..1254cbff4a6c 100644
--- a/nixos/tests/mediamtx.nix
+++ b/nixos/tests/mediamtx.nix
@@ -23,6 +23,8 @@ import ./make-test-python.nix ({ pkgs, lib, ...} :
           DynamicUser = true;
           Restart = "on-failure";
           RestartSec = "1s";
+          # restart service without going through failed/inactive state that confuses wait_for_unit
+          RestartMode = "direct";
           TimeoutStartSec = "10s";
           ExecStart = "${lib.getBin pkgs.ffmpeg-headless}/bin/ffmpeg -re -f lavfi -i smptebars=size=800x600:rate=10 -c libx264 -f flv rtmp://localhost:1935/test";
         };
@@ -37,6 +39,8 @@ import ./make-test-python.nix ({ pkgs, lib, ...} :
           DynamicUser = true;
           Restart = "on-failure";
           RestartSec = "1s";
+          # restart service without going through failed/inactive state that confuses wait_for_unit
+          RestartMode = "direct";
           TimeoutStartSec = "10s";
           ExecStart = "${lib.getBin pkgs.ffmpeg-headless}/bin/ffmpeg -y -re -i rtmp://localhost:1935/test -f flv /dev/null";
         };
