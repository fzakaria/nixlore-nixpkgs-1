From: "Hubert Jasudowicz" <hubert.jasudowicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sommelier: Fix update script
Date: Fri, 03 Jan 2025 22:20:58 +0000
Message-ID: <370732.patch.f09c58a73426@nixpkgs.nixlore.dev>
In-Reply-To: <370732@nixpkgs.nixlore.dev>
References: <370732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370732/commits/f09c58a7342673db39e84b6a9c5660f0dda01b16
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sommelier/update.py | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/sommelier/update.py b/pkgs/applications/window-managers/sommelier/update.py
index 03898c9ccdd8..9c514696cbaa 100755
--- a/pkgs/applications/window-managers/sommelier/update.py
+++ b/pkgs/applications/window-managers/sommelier/update.py
@@ -20,14 +20,17 @@ from urllib.request import urlopen
 # documented.
 with urlopen('https://chromiumdash.appspot.com/cros/download_serving_builds_csv?deviceCategory=ChromeOS') as resp:
     reader = csv.reader(map(bytes.decode, resp))
-    header = reader.__next__()
+    header = next(reader)
     cr_stable_index = header.index('cr_stable')
     cros_stable_index = header.index('cros_stable')
     chrome_version = []
     platform_version = []
 
     for line in reader:
-        this_chrome_version = list(map(int, line[cr_stable_index].split('.')))
+        this_chrome_version_str = line[cr_stable_index]
+        if "no update" in this_chrome_version_str:
+            continue
+        this_chrome_version = list(map(int, this_chrome_version_str.split('.')))
         this_platform_version = list(map(int, line[cros_stable_index].split('.')))
         chrome_version = max(chrome_version, this_chrome_version)
         platform_version = max(platform_version, this_platform_version)
