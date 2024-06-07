From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: 9.6.0 -> 9.7.1
Date: Fri, 07 Jun 2024 00:28:14 +0000
Message-ID: <299800.c2153633967@nixpkgs.nixlore.dev>
In-Reply-To: <299800@nixpkgs.nixlore.dev>
References: <299800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299800#issuecomment-2153633967
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this build failure when I try this patch on top of e8057b67ebf307f01bdcc8fba94d94f75039d1f6 (current nixos-unstable) on x86_64-linux:

```
$ nix-build . -A peazip -I nixpkgs-overlays=/var/empty
this derivation will be built:
  /nix/store/3bsgmk07fnrd1r2qarfj5fgsmc2ck5qi-peazip-9.7.1.drv
building '/nix/store/3bsgmk07fnrd1r2qarfj5fgsmc2ck5qi-peazip-9.7.1.drv'...
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/62xj7hg4xa7lq4mmp7r7yqkqrl2v23iy-source
source root is source/peazip-sources
Running phase: patchPhase
substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'dev/peach.pas')
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
/build/source/peazip-sources/dev /build/source/peazip-sources
SetupCompilerFilename: Searching compiler ...
SearchCompilerCandidates Value=fpc File=/nix/store/rn8irkhixy7z0vvs9q3x8vwh5ghcgwqj-fpc-3.2.2/bin/fpc
SetupCompilerFilename: using /nix/store/rn8irkhixy7z0vvs9q3x8vwh5ghcgwqj-fpc-3.2.2/bin/fpc
Hint: (lazarus) storing Lazarus directory "/nix/store/f2mhdh6yn8hhfqpkblsv84dyajc0issk-lazarus-gtk2-3.2-0/share/lazarus/" Compiler path "/nix/store/rn8irkhixy7z0vvs9q3x8vwh5ghcgwqj-fpc-3.2.2/bin/fpc" in "/build/tmp.99B9tc6LJf/.lazarus/environmentoptions.xml"
Hint: (lazarus) Missing state file of LCL 3.2: /nix/store/f2mhdh6yn8hhfqpkblsv84dyajc0issk-lazarus-gtk2-3.2-0/share/lazarus/lcl/units/x86_64-linux/qt5/lcl.compiled
Hint: (lazarus) normal output directory of package LCL 3.2 is not writable: "/nix/store/f2mhdh6yn8hhfqpkblsv84dyajc0issk-lazarus-gtk2-3.2-0/share/lazarus/lcl/units/x86_64-linux/qt5/"
TParsedCompilerOptions.SetOutputDirectoryOverride New=/build/tmp.99B9tc6LJf/.lazarus/lib/units/x86_64-linux/qt5
Hint: (lazarus) Missing state file of LCL 3.2: /build/tmp.99B9tc6LJf/.lazarus/lib/units/x86_64-linux/qt5/lcl.compiled
Hint: (lazarus) Missing state file of MetaDarkStyle 0.9: /build/source/peazip-sources/dev/metadarkstyle/lib/x86_64-linux/metadarkstyle.compiled
An unhandled exception occurred at $0000000000444A06:
EThread: Failed to create new thread
  $0000000000444A06
  $0000000000444E21
  $00000000009376F4
  $0000000000935858
  $000000000052F94A
  $00000000005AAA1B
  $00000000004056A6
  $0000000000405193
  $00000000004033EB
  $0000000000408C93
  $000000000040B979
```
