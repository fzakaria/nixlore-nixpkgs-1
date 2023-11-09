From: "boeyms" <boeyms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdc: 11.4.0 -> 13.2.0, bootstrap from gdc11
Date: Thu, 09 Nov 2023 03:29:50 +0000
Message-ID: <261947.rc1387443652@nixpkgs.nixlore.dev>
In-Reply-To: <261947.rc1366794979@nixpkgs.nixlore.dev>
References: <261947@nixpkgs.nixlore.dev> <261947.rc1366794979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261947#discussion_r1387443652
X-GitHub-Login: boeyms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16245,15 +16245,57 @@ with pkgs;
> [...]
> +  gdc13 = wrapCC (gcc13.cc.override {
> +    name = "gdc";
> +    langCC = true;
> +    langC = true;
> +    langD = true;
> +    profiledCompiler = false;
> +    gdc = gdc11; # gdc>=12 requires gdc to bootstrap
> +    stdenv =

@emilytrau I can tell you why `overrideCC stdenv gnatboot12` was used to build `gnat12` on x86_84-darwin; I'd have to look into the gdc bootstrap process to see if the same reasons apply here.

The key part is what is explained in https://github.com/NixOS/nixpkgs/pull/209423/commits/82b88d2db629a06443a6d7befb8518dbb785d183 from https://github.com/NixOS/nixpkgs/pull/209423, both in the commit message and at https://github.com/NixOS/nixpkgs/pull/209423/commits/82b88d2db629a06443a6d7befb8518dbb785d183?diff=unified&w=0#diff-5bb3264ab3e5dc044855e48c8c2c1ac4b7883da5de9db2a4c4e094030dee7c2cR62-R80.  However, it may help if I explain things differently and more fully here.

- For NixOS on x86_64-darwin, at least at the time I created that PR, we had two assemblers to worry about.
  - The assembler from the Nixpkgs `cctools-port` package, which is used only on Darwin, and which Nixpkgs used as part of its default Darwin stdenv.  This turns out to be a fork of a very old version (1.x) of the GNU assembler, and was originally forked by Apple to serve as the assembler for the original versions of Mac OS X and Xcode.
  - The LLVM/Clang integrated assembler that now comes with Xcode, which replaced the above assembler in Xcode once Apple considered it mature enough.
- It so happens that the two assemblers use incompatible syntax for some x86-64 instructions, such as those classified as quadword interunit moves (e.g. a 64-bit move from an XMM register to the RBP register).
- It also so happens that:
  - any given build of GCC (of which GNAT is a part) detects, configures and fixes at build time to only emit one of those assembly syntaxes;
  - quadword interunit moves appear to be unavoidably emitted when building GNAT 12.x on x86_64-darwin; and
  - the only available GNAT bootstrap compilers for x86_64-darwin all emit quadword interunit moves with syntax recognised by the Clang integrated assembler that now comes with Xcode, but not the `cctools-port` assembler.
- All of this meant that, in order for Nixpkgs to build GNAT 12.x on and for x86_64-darwin, the build environment to build GNAT 12.x needed to have _both_ of the above assemblers in it:
  - the Clang integrated assembler so that, when building the GNAT stage 1 compiler from source, the assembly emitted by the GNAT bootstrap compiler can actually be assembled into object code; and
  - the `cctools-port` assembler so that the stage 1, 2 and 3 compilers can all be built to emit assembly for _that_ assembler (with stage 1 being built with the _other_ assembler, but stage 2 & 3 then being built with this one).
- The only way that I could see to get both assemblers and the GNAT bootstrap compiler into the build environment for GNAT 12.x was to:
  - change the stdenv so that its compiler was the GNAT bootstrap compiler package, and then
  - when on x86_64-darwin, have the GNAT bootstrap compiler package come with both of the above assemblers (via setting the `bintools` attribute at https://github.com/NixOS/nixpkgs/pull/209423/commits/f061f3ead59edc78259f537669afb15ac268e055#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22R14500-R14502 to a custom package that actually contained both assemblers).
