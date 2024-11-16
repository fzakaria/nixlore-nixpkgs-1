From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] pkgs/os-specific/darwin/apple-source-releases/libiconv: remove unused static-setup-hook.sh
Date: Sat, 16 Nov 2024 03:07:47 +0000
Message-ID: <356338.patch.8cd2123b25f0@nixpkgs.nixlore.dev>
In-Reply-To: <356338@nixpkgs.nixlore.dev>
References: <356338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356338/commits/8cd2123b25f0f31c58344f6212fce818b7b01e79
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oversight in ca4dd24306946b5357036b96f2c323b4e2ffcfde.

(cherry picked from commit aed77ec778a49f5bc060fb27cfd5ed0cca43d6c9)
---
 .../apple-source-releases/libiconv/static-setup-hook.sh      | 5 -----
 1 file changed, 5 deletions(-)
 delete mode 100644 pkgs/os-specific/darwin/apple-source-releases/libiconv/static-setup-hook.sh

diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/static-setup-hook.sh b/pkgs/os-specific/darwin/apple-source-releases/libiconv/static-setup-hook.sh
deleted file mode 100644
index 2ad108b82f1d..000000000000
--- a/pkgs/os-specific/darwin/apple-source-releases/libiconv/static-setup-hook.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-# Darwin’s dynamic libiconv reexports libcharset, so reproduce that in static builds.
-if [ -z "${dontAddExtraLibs-}" ]; then
-    getHostRole
-    export NIX_LDFLAGS${role_post}+=" -lcharset"
-fi
