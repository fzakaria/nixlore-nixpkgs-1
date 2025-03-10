From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-chrome.passthru.updateScript: fix
Date: Mon, 10 Mar 2025 15:45:44 +0000
Message-ID: <388724.patch.818420c480e2@nixpkgs.nixlore.dev>
In-Reply-To: <388724@nixpkgs.nixlore.dev>
References: <388724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388724/commits/818420c480e242fdf997dae73fa7ca198d9ccf6a
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
--- SHOWING ERROR LOG FOR google-chrome-127.0.6533.99 ----------------------

/var/cache/nixpkgs-update/worker/worktree/google-chrome/pkgs/by-name/go/google-chrome/update.sh: line 65: uuidgen: command not found
```

Apparently `ryantm` bot doesn't even have util-linux in its PATH.

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/go/google-chrome/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/google-chrome/update.sh b/pkgs/by-name/go/google-chrome/update.sh
index e7d2988ffe0a..f31a67b4b700 100755
--- a/pkgs/by-name/go/google-chrome/update.sh
+++ b/pkgs/by-name/go/google-chrome/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p curl jq gawk libossp_uuid libxml2 nix
+#!nix-shell -I nixpkgs=./. -i bash -p curl jq gawk libossp_uuid libuuid libxml2 nix
 # shellcheck shell=bash
 
 set -euo pipefail
