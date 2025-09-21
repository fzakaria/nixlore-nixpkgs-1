From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zathura: Doesn't open pdf files.
Date: Sun, 21 Sep 2025 07:26:05 +0000
Message-ID: <406988.c3315592193@nixpkgs.nixlore.dev>
In-Reply-To: <406988@nixpkgs.nixlore.dev>
References: <406988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406988#issuecomment-3315592193
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I figured out the issue: you basically broke (your) nixpkgs (instance).

Couple things:
* Stop using `packageOverrides` (always use `overlays` if you need to modify your entire nixpkgs instance, `packageOverrides` is fundamentally broken and should be deprecated, it's shocking how users still manage to find out about it)
* If you can avoid even the overlays, avoid it!


https://github.com/magnetophon/nixosConfig/blob/103131cdcbe57aef21c4dd012daeeeb1b9933eb7/music.nix#L28-L36

> ```nix
>     nixpkgs = {
>         config.packageOverrides = pkgs: rec {
>             guitarix = pkgs.guitarix.override { optimizationSupport = true; }; # TODO: upstream
>             plugins = [
>                 helmholtz
>                 timbreid
>                 maxlib
>                 zexy
>                 puremapping
>                 cyclone
>                 mrpeach
>             ];
> ```

Anyway, here you essentially created a thing called `pkgs.plugins`. Which means _any_ package that takes a `plugins` arg (`zathura` for example) will get fed these values, clobbering whatever they were actually expecting.

https://github.com/NixOS/nixpkgs/blob/587f34fcb52003d0947396b2888b82777ad96ed5/pkgs/applications/misc/zathura/wrapper.nix#L13-L18

This is also why `useMupdf` had no effect.

Hence: **remove the `packageOverrides` for `plugins` entirely.**

Also, next time, I suggest asking on https://discourse.nixos.org, as that's more of a help forum and will IME be far more likely to get attention on your question than here.
