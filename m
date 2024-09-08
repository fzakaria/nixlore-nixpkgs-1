From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swift: fix hardeningCFlags
Date: Sun, 08 Sep 2024 20:05:28 +0000
Message-ID: <340586.patch.a2c8cfc2fe7f@nixpkgs.nixlore.dev>
In-Reply-To: <340586@nixpkgs.nixlore.dev>
References: <340586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340586/commits/a2c8cfc2fe7ffab061e3099f4b167416a9158297
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those have been split up in #246244, but that PR forgot to adjust the
swift package.
---
 pkgs/development/compilers/swift/wrapper/wrapper.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/wrapper/wrapper.sh b/pkgs/development/compilers/swift/wrapper/wrapper.sh
index 5cd5d8da8819..a998dec0c907 100644
--- a/pkgs/development/compilers/swift/wrapper/wrapper.sh
+++ b/pkgs/development/compilers/swift/wrapper/wrapper.sh
@@ -208,8 +208,8 @@ done
 for i in ${NIX_SWIFTFLAGS_COMPILE_BEFORE:-}; do
     extraBefore+=("$i")
 done
-addCFlagsToList extraAfter $NIX_CFLAGS_COMPILE_@suffixSalt@
-addCFlagsToList extraBefore ${hardeningCFlags[@]+"${hardeningCFlags[@]}"} $NIX_CFLAGS_COMPILE_BEFORE_@suffixSalt@
+addCFlagsToList extraAfter ${hardeningCFlagsAfter[@]+"${hardeningCFlagsAfter[@]}"} $NIX_CFLAGS_COMPILE_@suffixSalt@
+addCFlagsToList extraBefore ${hardeningCFlagsBefore[@]+"${hardeningCFlagsBefore[@]}"} $NIX_CFLAGS_COMPILE_BEFORE_@suffixSalt@
 
 if [ "$dontLink" != 1 ]; then
 
