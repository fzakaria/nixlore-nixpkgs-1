From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] pkgs/os-specific/darwin/apple-source-releases/libiconv: remove unused static-setup-hook.sh
Date: Fri, 15 Nov 2024 19:12:09 +0000
Message-ID: <356254.patch.aed77ec778a4@nixpkgs.nixlore.dev>
In-Reply-To: <356254@nixpkgs.nixlore.dev>
References: <356254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356254/commits/aed77ec778a49f5bc060fb27cfd5ed0cca43d6c9
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oversight in ca4dd24306946b5357036b96f2c323b4e2ffcfde.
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
