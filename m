From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtracefs: remove unused valgrind
Date: Sun, 20 Jul 2025 22:42:02 +0000
Message-ID: <410769.c3094837758@nixpkgs.nixlore.dev>
In-Reply-To: <410769@nixpkgs.nixlore.dev>
References: <410769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410769#issuecomment-3094837758
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I looked what's wrong and the conclusion is that it could never work in Nix sandbox. Basically, the test suite needs root to manipulate `/sys/kernel/tracing`. And even if we open the sandbox to allow that, if two test suites run in parallel they would collide. We definitely don't want this.

A part of the problem was that `meson` didn't see the failure of the test suite. I've [sent a patch upstream](https://lore.kernel.org/linux-trace-devel/20250720221617.695311-1-michal.sojka@cvut.cz/T/#m429f2ad408bbdd71859e1fae83953ad575804c69) to not fool other people in thinking that the test suite passes while it doesn't.

So I think the first version of your PR was mostly correct. For your convenience, I think this diff makes required changes:

```diff
diff --git a/pkgs/by-name/li/libtracefs/package.nix b/pkgs/by-name/li/libtracefs/package.nix
index ec46440d0108..aff697478346 100644
--- a/pkgs/by-name/li/libtracefs/package.nix
+++ b/pkgs/by-name/li/libtracefs/package.nix
@@ -8,13 +8,11 @@
   xmlto,
   docbook_xml_dtd_45,
   docbook_xsl,
-  valgrind,
   sourceHighlight,
   meson,
   flex,
   bison,
   ninja,
-  cunit,
   gitUpdater,
   fetchpatch,
 }:
@@ -66,14 +64,7 @@ stdenv.mkDerivation rec {
     "docs"
   ];
 
-  doCheck = lib.meta.availableOn stdenv.hostPlatform valgrind;
-
-  nativeCheckInputs = [ valgrind ];
-  checkInputs = [ cunit ];
-
-  mesonCheckFlags = [
-    "--wrapper=valgrind"
-  ];
+  doCheck = false;              # needs root
 
   passthru.updateScript = gitUpdater {
     # No nicer place to find latest release.
```

And when we're at it, can I ask you for help with merging https://github.com/NixOS/nixpkgs/pull/399980?
