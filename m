From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Sun, 08 Jun 2025 20:14:45 +0000
Message-ID: <395169.c2954258226@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2954258226
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This definition attempts to build and fails due to the seemingly unrelated issue with `libarchive`:
> 
> ```
> ld64 = pkgs.ld64.overrideAttrs (old: {
>   patches = old.patches ++ [./Dedupe-RPATH-entries.patch];
> });
> 
> emacs30 =
>   (pkgs.emacs30.override {
>     withImageMagick = true;
>     withNativeCompilation = true;
>   }).overrideAttrs(attrs: {
>     configureFlags = attrs.configureFlags ++ [
>       "--disable-gc-mark-trace"
>     ];
>   });
> ```
> 
> This version consumes memory until being killed by the OS:
> 
> ```
> emacs30 =
>   let pkgs' = pkgs.extend(_: prev: {
>     ld64 = prev.ld64.overrideAttrs (old: {
>       patches = old.patches ++ [./Dedupe-RPATH-entries.patch];
>     })
>   }); in
>   (pkgs'.emacs30.override {
>     withImageMagick = true;
>     withNativeCompilation = true;
>   }).overrideAttrs(attrs: {
>     configureFlags = attrs.configureFlags ++ [
>       "--disable-gc-mark-trace"
>     ];
>   });
> ```
> 
> I can't quite see the difference, but I've never tried using `extend` in this way before...

I also encountered the endless memory suck with subsequent oom kill when using pkgs.extend. I suspect some undetected infinite loop in the eval somehow.

This loops indefinitely and keeps eating memory:

```nix
{ pkgs, ... }: {
  nixpkgs.overlays = [
    (final: prev: {
      emacs = let
        patchedPkgs = pkgs.extend (efinal: eprev: {
          ld64 = eprev.ld64.overrideAttrs (old: {
            patches = old.patches or [] ++ [ ./dedupe-rpath-entries.patch ];
          });
        });
      in
        patchedPkgs.emacs;
    })
  ];
  ...
```

While this starts building OK:

```nix
{ flake-inputs, pkgs, ... }: {
  nixpkgs.overlays = [
    (final: prev: {
      emacs = let
        patchedPkgs = flake-inputs.nixpkgs.legacyPackages.${pkgs.system}.extend (efinal: eprev: {
          ld64 = eprev.ld64.overrideAttrs (old: {
            patches = old.patches or [] ++ [ ./dedupe-rpath-entries.patch ];
          });
        });
      in
        patchedPkgs.emacs;
    })
  ];
  ...
```

NB using `extend` directly on the nixpkgs input from the flake rather than on the argument to the nix-darwin module.

Currently waiting to see if the rebuild actually succeeds.


UPDATE: can confirm this works 👍 . Don't forget to `.override { withNativeCompilation = true; }`. Thanks for the patch @simmsb !
