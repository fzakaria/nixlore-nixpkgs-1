From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {ghc,haskellPackages}: first pass at working on FreeBSD
Date: Wed, 24 Jul 2024 18:11:50 +0000
Message-ID: <328785.rc1690235817@nixpkgs.nixlore.dev>
In-Reply-To: <328785.rc1690224583@nixpkgs.nixlore.dev>
References: <328785@nixpkgs.nixlore.dev> <328785.rc1690224583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328785#discussion_r1690235817
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -426,9 +427,11 @@ stdenv.mkDerivation ({
>    # GHC currently ships an edited config.sub so ghcjs is accepted which we can not rollback
>    ${if targetPlatform.isGhcjs then "dontUpdateAutotoolsGnuConfigScripts" else null} = true;
>  
> +  # FreeBSD prebuilts are built for x86_64-portbld-freebsd instead of x86_64-unknown-freebsd

On master this should do it
```diff
diff --git a/configure.ac b/configure.ac
index 70e2d5a196..980c578ac4 100644
--- a/configure.ac
+++ b/configure.ac
@@ -767,18 +767,6 @@ AC_ARG_ENABLE(dtrace,

 HaveDtrace=NO

-AC_PATH_PROG(DtraceCmd,dtrace)
-if test "x$EnableDtrace" = "xyes"; then
-  if test -n "$DtraceCmd"; then
-    if test "x$TargetOS_CPP-$TargetVendor_CPP" = "xdarwin-apple" \
-      -o "x$TargetOS_CPP-$TargetVendor_CPP" = "xfreebsd-portbld" \
-      -o "x$TargetOS_CPP-$TargetVendor_CPP" = "xsolaris2-unknown"; then
-      HaveDtrace=YES
-    fi
-  fi
-fi
-AC_SUBST(HaveDtrace)
-
 AC_PATH_PROG(HSCOLOUR,HsColour)
 # HsColour is passed to Cabal, so we need a native path
 if test "$HostOS"      = "mingw32" && \
diff --git a/m4/fptools_set_c_ld_flags.m4 b/m4/fptools_set_c_ld_flags.m4
index 13913709c9..8d51d350cc 100644
--- a/m4/fptools_set_c_ld_flags.m4
+++ b/m4/fptools_set_c_ld_flags.m4
@@ -33,7 +33,7 @@ AC_DEFUN([FPTOOLS_SET_C_LD_FLAGS],
     esac

     case $$1 in
-    i386-portbld-freebsd*)
+    i386-*-freebsd*)
         $2="$$2 -march=i686"
         ;;
     x86_64-unknown-solaris2)
```

`HaveDtrace` is dead code since the make build system was deleted leaving just Hadrian.
