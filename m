From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elvis: unbreak darwin
Date: Sat, 19 Apr 2025 20:23:41 +0000
Message-ID: <400092.c2816853801@nixpkgs.nixlore.dev>
In-Reply-To: <400092@nixpkgs.nixlore.dev>
References: <400092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400092#issuecomment-2816853801
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I was able to successfully build on macOS with:

```diff
diff --git a/pkgs/by-name/el/elvis/package.nix b/pkgs/by-name/el/elvis/package.nix
index b3740b94bfe2..7a7fdd628439 100644
--- a/pkgs/by-name/el/elvis/package.nix
+++ b/pkgs/by-name/el/elvis/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {

   buildInputs = [ ncurses ];

-  configureFlags = [ "--ioctl=termios" ];
+  configureFlags = [ "--ioctl=termios" "--libs='-lncurses'" ];

   strictDeps = false;

@@ -45,6 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '-lcurses' '-lncurses'
   '';

+  postConfigure = ''
+    echo '#undef NEED_MEMMOVE' >> config.h
+    echo '#define NEED_IOCTL_H' >> config.h
+  '';
+
   installPhase = ''
     runHook preInstall
```

and I don't think either of those changes strictly need to be guarded by an is-darwin check - maybe the NEED_IOCTL_H one

The configure script is a hot mess for use on Nix, because it's looking in a set of hardcoded locations for header files/libraries. Not really ideal for us :/
