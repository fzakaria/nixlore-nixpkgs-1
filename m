From: "Magnus Holm" <judofyr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: Enter C++ mode when -lc++ is passed
Date: Fri, 24 Nov 2023 18:55:34 +0000
Message-ID: <269694.patch.86e61426eb5b@nixpkgs.nixlore.dev>
In-Reply-To: <269694@nixpkgs.nixlore.dev>
References: <269694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269694/commits/86e61426eb5be999d59834ebbbf6a1d01e80c87a
X-GitHub-Login: judofyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When linking C++ programs in LLVM we're currently explicitly passing
in -lc++abi as this appears to be required by recent versions of
Clang. However, it also appears to b common for packages to use
the C compiler to link binaries which uses C++, in which case they
do pass in -lc++. This changes the wrapper to also take this into
consideration and enter "C++ mode" whenever -lc++ is passed as an
argument.

Fixes nixos/nixpkgs#166205
---
 pkgs/build-support/cc-wrapper/cc-wrapper.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index b8d170df01b7..899429f6bc06 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -48,6 +48,7 @@ while (( "$n" < "$nParams" )); do
         -nostdlib) cxxLibrary=0 ;;
         -x*-header) dontLink=1 ;; # both `-x c-header` and `-xc-header` are accepted by clang
         -xc++*) isCxx=1 ;;        # both `-xc++` and `-x c++` are accepted by clang
+        -lc++*) isCxx=1 ;;
         -x)
             case "$p2" in
                 *-header) dontLink=1 ;;
