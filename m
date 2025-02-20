From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] androidenv: simplify updating, track latest, and recurseIntoAttrs all packages
Date: Thu, 20 Feb 2025 08:14:39 +0000
Message-ID: <379534.c2670758119@nixpkgs.nixlore.dev>
In-Reply-To: <379534@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534#issuecomment-2670758119
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After manual modification to the repo.json:

`NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE=1 nix-shell maintainers/scripts/update.nix --argstr package androidenv.test-suite --argstr commit true`
```
commit 3a419de475219862e46466a58791345743cbbb5d (HEAD -> androidenv/autoupdate)
Author: Morgan Jones <me@numin.it>
Date:   Thu Feb 20 08:13:18 2025 +0000

    androidenv: build-tools: 35.0.0 -> 35.0.1; cmdline-tools: 16.0 -> 17.0; cmake: 3.31.4 -> 3.31.5
    
    Performed the following automatic androidenv updates:
    
    - build-tools: 35.0.0 -> 35.0.1
    - cmdline-tools: 16.0 -> 17.0
    - cmake: 3.31.4 -> 3.31.5
    
    Tests exited with status: 0

diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json
index 388aa1ac9a93..b6314fdb85a1 100644
--- a/pkgs/development/mobile/androidenv/repo.json
+++ b/pkgs/development/mobile/androidenv/repo.json
@@ -13900,9 +13900,9 @@
     }
   },
   "latest": {
-    "build-tools": "35.0.0",
-    "cmake": "3.31.4",
-    "cmdline-tools": "16.0",
+    "build-tools": "35.0.1",
+    "cmake": "3.31.5",
+    "cmdline-tools": "17.0",
     "emulator": "35.4.8",
     "ndk": "28.0.13004108",
     "ndk-bundle": "22.1.7171670",
```
