From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] containers.*.config.nixpkgs: use `host.pkgs.stdenv.hostPlatform`
Date: Sun, 18 Aug 2024 23:17:23 +0000
Message-ID: <335660.rc1721084294@nixpkgs.nixlore.dev>
In-Reply-To: <335660.rc1721067990@nixpkgs.nixlore.dev>
References: <335660@nixpkgs.nixlore.dev> <335660.rc1721067990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335660#discussion_r1721084294
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -488,7 +488,9 @@ in
> [...]
>                          _file = "module at ${__curPos.file}:${toString __curPos.line}";
>                          config = {
> -                          nixpkgs = if options.nixpkgs?hostPlatform && host.options.nixpkgs.hostPlatform.isDefined
> +                          nixpkgs = if options.nixpkgs?pkgs && host.options.nixpkgs.pkgs.isDefined
> +                                    then { inherit (host.config.nixpkgs) pkgs; }
> +                                    else if options.nixpkgs?hostPlatform && host.options.nixpkgs.hostPlatform.isDefined
>                                      then { inherit (host.config.nixpkgs) hostPlatform; }
>                                      else { inherit (host.config.nixpkgs) localSystem; }

That doesn't solve the problem because none of `host.config.nixpkgs.{hostPlatform,localSystem,system}` are set.  Only `host.config.nixpkgs.pkgs` is set.

However, I *think* what might work is something like

```nix
if options.nixpkgs?pkgs && host.options.nixpkgs.pkgs.isDefined
then { localSystem = host.config.nixpkgs.pkgs.stdenv.system; }
else if …
```

… or something similar
