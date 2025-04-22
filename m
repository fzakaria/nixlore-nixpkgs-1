From: "Tiago Scolari" <git@tscolari.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix Displaylink's suspend script when DL is not running
Date: Tue, 22 Apr 2025 09:21:34 +0000
Message-ID: <400779.patch.760ce4898e51@nixpkgs.nixlore.dev>
In-Reply-To: <400779@nixpkgs.nixlore.dev>
References: <400779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400779/commits/760ce4898e513c209b439f36b2c6553b64498021
X-GitHub-Login: tscolari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current script will wait forever for the output pipe when
DisplayLink is not running, this happens because flushing the
bytes are done without checking if the output pipe exists.
Which makes the read timeout to be ignored, and the whole script
being blocked waiting for the file to exist.

This changes the script to test if both pipes are up before any action,
this is a good indicative that the DisplayLinkManager is running.
---
 nixos/modules/hardware/video/displaylink.nix | 24 ++++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/hardware/video/displaylink.nix b/nixos/modules/hardware/video/displaylink.nix
index 9433be89b5d5..bc2b8837034a 100644
--- a/nixos/modules/hardware/video/displaylink.nix
+++ b/nixos/modules/hardware/video/displaylink.nix
@@ -43,16 +43,20 @@ in
     services.udev.packages = [ displaylink ];
 
     powerManagement.powerDownCommands = ''
-      #flush any bytes in pipe
-      while read -n 1 -t 1 SUSPEND_RESULT < /tmp/PmMessagesPort_out; do : ; done;
-
-      #suspend DisplayLinkManager
-      echo "S" > /tmp/PmMessagesPort_in
-
-      #wait until suspend of DisplayLinkManager finish
-      if [ -f /tmp/PmMessagesPort_out ]; then
-        #wait until suspend of DisplayLinkManager finish
-        read -n 1 -t 10 SUSPEND_RESULT < /tmp/PmMessagesPort_out
+      # Check if DisplayLink pipes exist
+      if [ -p /tmp/PmMessagesPort_in ] && [ -f /tmp/PmMessagesPort_out ]; then
+        # Flush any bytes in pipe
+        while read -n 1 -t 1 SUSPEND_RESULT < /tmp/PmMessagesPort_out; do : ; done;
+
+        # Send suspend signal
+        echo "S" > /tmp/PmMessagesPort_in
+
+        # Wait with timeout for response
+        if read -n 1 -t 10 SUSPEND_RESULT < /tmp/PmMessagesPort_out; then
+          echo "DisplayLinkManager suspended successfully"
+        else
+          echo "DisplayLinkManager suspend timed out, continuing anyway"
+        fi
       fi
     '';
 
