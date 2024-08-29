From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use a consistent meta.priority default
Date: Thu, 29 Aug 2024 19:26:48 +0000
Message-ID: <338223.rc1737000925@nixpkgs.nixlore.dev>
In-Reply-To: <338223.rc1736710248@nixpkgs.nixlore.dev>
References: <338223@nixpkgs.nixlore.dev> <338223.rc1736710248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338223#discussion_r1737000925
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/powerline-symbols/default.nix b/pkgs/data/fonts/powerline-symbols/default.nix
> @@ -5,7 +5,7 @@ let
>  in runCommand "powerline-symbols-${version}" {
>    meta = {
>      inherit (powerline.meta) license;
> -    priority = (powerline.meta.priority or 0) + 1;
> +    priority = (powerline.meta.priority or lib.meta.defaultPriority) + 1;

I think it's meant to make the powerline symbols not cause a conflict with the Python powerline application, from which they're copied.

They're the same:

```
$ nix-build --no-out-link -A powerline -A powerline-symbols | xargs fd -tf 'otf|conf' | xargs sha1sum | sort | rg -A1 -- -symbols-2.8.3
15dc17df4158eef4e0605d3637b903269aa61754  /nix/store/23alb0rgiixp6n4s2givj5406j7xv2fq-powerline-symbols-2.8.3/etc/fonts/conf.d/10-powerline-symbols.conf
15dc17df4158eef4e0605d3637b903269aa61754  /nix/store/2dcvqi45pdi191y5rkqa1igz6988xjkc-python3.12-powerline-2.8.3/etc/fonts/conf.d/10-powerline-symbols.conf
--
b5eff3c621132f75195c2cef18ba06d65547646b  /nix/store/23alb0rgiixp6n4s2givj5406j7xv2fq-powerline-symbols-2.8.3/share/fonts/OTF/PowerlineSymbols.otf
b5eff3c621132f75195c2cef18ba06d65547646b  /nix/store/2dcvqi45pdi191y5rkqa1igz6988xjkc-python3.12-powerline-2.8.3/share/fonts/OTF/PowerlineSymbols.otf
```

So I think we're restoring the author's intent. If there's a conflict between these packages, prefer the source package over the derived package.
