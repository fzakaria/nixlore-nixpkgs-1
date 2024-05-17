From: "gcleroux" <gcleroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: add wayland support
Date: Fri, 17 May 2024 02:16:31 +0000
Message-ID: <295447.rc1604258145@nixpkgs.nixlore.dev>
In-Reply-To: <295447.rc1602877893@nixpkgs.nixlore.dev>
References: <295447@nixpkgs.nixlore.dev> <295447.rc1602877893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295447#discussion_r1604258145
X-GitHub-Login: gcleroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bazecor/default.nix b/pkgs/applications/misc/bazecor/default.nix
> @@ -17,12 +17,15 @@ appimageTools.wrapAppImage rec {
>      # Workaround for https://github.com/Dygmalab/Bazecor/issues/370
>      postExtract = ''
>        substituteInPlace \
> -        $out/usr/lib/bazecor/resources/app/.webpack/main/index.js \
> -        --replace \
> +        $out/usr/lib/${pname}/resources/app/.webpack/main/index.js \

> Don't reference `pname` everywhere. It's of no use.

This is a bit overzealous and opinionated for no valid reason other than personal preference as far as I can tell. 
I'm happy to adjust the PR to fit the contributing guidelines, but I don't think this is discouraged.

I can find many example in `nixpkgs` where exactly this approach is used:

https://github.com/NixOS/nixpkgs/blob/33d1e753c82ffc557b4a585c77de43d4c922ebb5/pkgs/os-specific/linux/uhk-agent/default.nix#L14-L19
https://github.com/NixOS/nixpkgs/blob/33d1e753c82ffc557b4a585c77de43d4c922ebb5/pkgs/by-name/co/codux/package.nix#L18-L25
https://github.com/NixOS/nixpkgs/blob/33d1e753c82ffc557b4a585c77de43d4c922ebb5/pkgs/tools/networking/requestly/default.nix#L17-L23

All of this to say, it's just a matter of where I took inspiration from and what you personally prefer and I don't feel like this debate is of any value.
