From: =?utf-8?q?Juan_Pedro_Bol=C3=ADvar_Puente?= <raskolnikov@gnu.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: fix detect C++ when passing -std=...
Date: Wed, 28 May 2025 00:48:17 +0000
Message-ID: <411581.patch.d353759990d8@nixpkgs.nixlore.dev>
In-Reply-To: <411581@nixpkgs.nixlore.dev>
References: <411581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411581/commits/d353759990d84217704ef1cca73f385ec9296b56
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some build systems (e.g. Bazel) really prefer to use the non `++`
version of the compiler, yet they do not pass `-xc++` but instead they
rely on passing `-std=c++17` to the compiler.

This makes sure that the Nix compiler wrapper notices that we are
trying to build C++, as otherwise it won't set up the lookup of the
standard library properly.
---
 pkgs/build-support/cc-wrapper/cc-wrapper.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index a6120931381e..dadfabecc5e4 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -49,6 +49,8 @@ while (( "$n" < "$nParams" )); do
         -nostdinc++) cxxInclude=0 ;;
         -nostdlib) cxxLibrary=0 ;;
         -x*-header) dontLink=1 ;; # both `-x c-header` and `-xc-header` are accepted by clang
+        -std=c++*) isCxx=1 ;;     # these are also ways to enable c++!
+        -std=gnu++*) isCxx=1 ;;   # ...the gnu versions of c++ as well
         -xc++*) isCxx=1 ;;        # both `-xc++` and `-x c++` are accepted by clang
         -x)
             case "$p2" in
