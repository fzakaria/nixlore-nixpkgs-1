From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] limine-builder: fix config call syntax
Date: Thu, 12 Jun 2025 16:20:41 +0000
Message-ID: <416188.patch.764747dfd4e2@nixpkgs.nixlore.dev>
In-Reply-To: <416188@nixpkgs.nixlore.dev>
References: <416188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416188/commits/764747dfd4e2c11239fd6a05bc9f1c25f02048c2
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 nixos/modules/system/boot/loader/limine/limine-install.py | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index 9279c3927b4f..9a447d3838fd 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -260,7 +260,7 @@ def install_bootloader() -> None:
             partition formatted as FAT.
         '''))
 
-    if config('secureBoot')['enable'] and not config('secureBoot')['createAndEnrollKeys'] and not os.path.exists("/var/lib/sbctl"):
+    if config('secureBoot', 'enable') and not config('secureBoot', 'createAndEnrollKeys') and not os.path.exists("/var/lib/sbctl"):
         print("There are no sbctl secure boot keys present. Please generate some.")
         sys.exit(1)
 
@@ -377,9 +377,9 @@ def install_bootloader() -> None:
                 print('error: failed to enroll limine config.', file=sys.stderr)
                 sys.exit(1)
 
-        if config('secureBoot')['enable']:
-            sbctl = os.path.join(config('secureBoot')['sbctl'], 'bin', 'sbctl')
-            if config('secureBoot')['createAndEnrollKeys']:
+        if config('secureBoot', 'enable'):
+            sbctl = os.path.join(config('secureBoot', 'sbctl'), 'bin', 'sbctl')
+            if config('secureBoot', 'createAndEnrollKeys'):
                 print("TEST MODE: creating and enrolling keys")
                 try:
                     subprocess.run([sbctl, 'create-keys'])
