From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/stage-1-init: Use udevadm wait
Date: Mon, 18 Mar 2024 10:41:34 +0000
Message-ID: <296876.patch.c03569623a0a@nixpkgs.nixlore.dev>
In-Reply-To: <296876@nixpkgs.nixlore.dev>
References: <296876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296876/commits/c03569623a0a9b5cdffee5dccd60683e20a125fe
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1-init.sh | 17 +----------------
 1 file changed, 1 insertion(+), 16 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index f7169113dcb2..771b476596ab 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -100,22 +100,7 @@ waitDevice() {
     # alas...  So just wait for a few seconds for the device to
     # appear.
     for dev in $device; do
-        if test ! -e $dev; then
-            echo -n "waiting for device $dev to appear..."
-            try=20
-            while [ $try -gt 0 ]; do
-                sleep 1
-                # also re-try lvm activation now that new block devices might have appeared
-                lvm vgchange -ay
-                # and tell udev to create nodes for the new LVs
-                udevadm trigger --action=add
-                if test -e $dev; then break; fi
-                echo -n "."
-                try=$((try - 1))
-            done
-            echo
-            [ $try -ne 0 ]
-        fi
+	udevadm wait --timeout=20 "$dev"
     done
 }
 
