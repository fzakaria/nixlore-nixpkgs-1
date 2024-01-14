From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Sun, 14 Jan 2024 07:15:23 +0000
Message-ID: <276050.rc1451670899@nixpkgs.nixlore.dev>
In-Reply-To: <276050.rc1451648435@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev> <276050.rc1451648435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#discussion_r1451670899
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/patches/disable-auto-update.patch b/pkgs/development/compilers/flutter/patches/disable-auto-update.patch
> @@ -1,16 +1,3 @@
> [...]
> -index 3532c23114..25dfcae4c7 100644
> ---- a/bin/internal/shared.sh
> -+++ b/bin/internal/shared.sh
> -@@ -229,8 +229,6 @@ function shared::execute() {
> -     exit 1
> -   fi
> -
> --  upgrade_flutter 7< "$PROG_NAME"

In that case, could we update the patch instead for now rather than removing it? I doubt it matters too much but after #280875 everything scares me...
```
diff --git a/bin/internal/shared.sh b/bin/internal/shared.sh
index 75d9d3013e..657ad3cb78 100644
--- a/bin/internal/shared.sh
+++ b/bin/internal/shared.sh
@@ -245,7 +245,7 @@ function shared::execute() {
   # and will corrupt each others' downloads.
   #
   # SHARED_NAME itself is prepared by the caller script.
-  upgrade_flutter 7< "$SHARED_NAME"
+  # upgrade_flutter 7< "$SHARED_NAME"
 
   BIN_NAME="$(basename "$PROG_NAME")"
   case "$BIN_NAME" in
```
