From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] freebsd: Don't discard request to strip installed binaries
Date: Tue, 14 May 2024 22:46:30 +0000
Message-ID: <311764.patch.adb5d91ed2c3@nixpkgs.nixlore.dev>
In-Reply-To: <311764@nixpkgs.nixlore.dev>
References: <311764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311764/commits/adb5d91ed2c3d135ca84b59e51b68b5a8c22d3c4
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/lib/install-wrapper.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/freebsd/lib/install-wrapper.sh b/pkgs/os-specific/bsd/freebsd/lib/install-wrapper.sh
index 91a7a2679f20..97a2aaab22c0 100644
--- a/pkgs/os-specific/bsd/freebsd/lib/install-wrapper.sh
+++ b/pkgs/os-specific/bsd/freebsd/lib/install-wrapper.sh
@@ -14,7 +14,6 @@ while (( $# )); do
   case $1 in
     -C) ;;
     -o | -g) shift ;;
-    -s) ;;
     -m | -l)
       # handle next arg so not counted as path arg
       args+=("$1" "$2")
