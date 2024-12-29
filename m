From: "ethernet8023" <ethernet8023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: trickle
Date: Sun, 29 Dec 2024 02:44:57 +0000
Message-ID: <368974.c2564592608@nixpkgs.nixlore.dev>
In-Reply-To: <368974@nixpkgs.nixlore.dev>
References: <368974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368974#issuecomment-2564592608
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following [this Arch Forums post](https://bbs.archlinux.org/viewtopic.php?id=295783), I applied the suggested patch:
```
diff --git a/configure.in b/configure.in
index 6ebf3b2..5c85682 100644
--- a/configure.in
+++ b/configure.in
@@ -198,6 +198,7 @@ if test "$HAVEMETHOD" = "no"; then
         AC_TRY_RUN(
         #include <dlfcn.h>
         #include <stdio.h>
+        #include <stdlib.h>
     
         int
         main(int argc, char **argv)
diff --git a/xdr.c b/xdr.c
index ed8bf5b..a20bbd9 100644
--- a/xdr.c
+++ b/xdr.c
@@ -103,7 +103,7 @@ xdr_msg(XDR *xdrs, struct msg *msg)
 {
 	X(xdr_short(xdrs, &msg->status));
 	X(xdr_union(xdrs, (int *)&msg->type, (char *)&msg->data,
-	      xdr_msg_discrim, _xdr_void));
+	      xdr_msg_discrim, (xdrproc_t)_xdr_void));
 
 	return (TRUE);
 }
```
as well as messing with a bunch of environment var stuff and preConfigure stuff:
```nix

      (final: prev: {
        trickle = prev.trickle.overrideAttrs (oldAttrs: {

          preConfigure = ''
            sed -i 's|libevent.a|libevent.so|' configure
            sed -i 's/if test "$HAVEMETHOD" = "no"; then/if false; then/' configure
            sed -i 's/exit(1)/exit(0)/' configure
            
            sed -i '1i#define DLOPENLIBC "${final.stdenv.cc.libc}/lib/libc.so.6"' trickle-overload.c
          '';

          env = (oldAttrs.env or {}) // {
            NIX_CFLAGS_COMPILE = toString ([
              "-I${final.libtirpc.dev}/include/tirpc"
              "-Wno-pointer-sign"
            ]);
          };

          patches = (oldAttrs.patches or []) ++ [
            ./trickle.patch
          ];
        });
      })
```
I'm really not quite sure how horrible of a hack this is, but this overlay does get `trickle` compiling for me, and thus will sit in my flake forevermore until someone who actually knows how configure / automake works comes along and fixes this cleanly :)
