From: "Vladimir Panteleev" <git@cy.md>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/luksroot: Replace string substitutions with while loops
Date: Tue, 31 Dec 2024 11:23:27 +0000
Message-ID: <369628.patch.253d6a4f4dc8@nixpkgs.nixlore.dev>
In-Reply-To: <369628@nixpkgs.nixlore.dev>
References: <369628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369628/commits/253d6a4f4dc8b271106720a6cc3884881eddd9c7
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid a very large string expansion when the "$secs" argument is a
large number.
---
 nixos/modules/system/boot/luksroot.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index c72aa1412000..678554f332ba 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -42,9 +42,11 @@ let
         if ! dev_exist $target; then
             echo -n "Waiting $secs seconds for $desc..."
             local success=false;
-            for try in $(seq $secs); do
+            local try=0
+            while [ $try -lt $secs ] ; do
                 echo -n "."
                 sleep 1
+                try=$((try+1))
                 if dev_exist $target; then
                     success=true
                     break
@@ -68,9 +70,11 @@ let
         if [ $? != 0 ]; then
             echo -n "Waiting $secs seconds for YubiKey to appear..."
             local success=false
-            for try in $(seq $secs); do
-                echo -n .
+            local try=0
+            while [ $try -lt $secs ] ; do
+                echo -n "."
                 sleep 1
+                try=$((try+1))
                 ykinfo -v 1>/dev/null 2>&1
                 if [ $? == 0 ]; then
                     success=true
@@ -95,9 +99,11 @@ let
         if [ $? != 0 ]; then
             echo -n "Waiting $secs seconds for GPG Card to appear"
             local success=false
-            for try in $(seq $secs); do
-                echo -n .
+            local try=0
+            while [ $try -lt $secs ] ; do
+                echo -n "."
                 sleep 1
+                try=$((try+1))
                 gpg --card-status > /dev/null 2> /dev/null
                 if [ $? == 0 ]; then
                     success=true
