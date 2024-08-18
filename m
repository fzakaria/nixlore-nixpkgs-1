From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] containers.*.config.nixpkgs: use `host.pkgs.stdenv.hostPlatform`
Date: Sun, 18 Aug 2024 23:30:39 +0000
Message-ID: <335660.rc1721087086@nixpkgs.nixlore.dev>
In-Reply-To: <335660.rc1721067990@nixpkgs.nixlore.dev>
References: <335660@nixpkgs.nixlore.dev> <335660.rc1721067990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335660#discussion_r1721087086
X-GitHub-Login: roberth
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

Oh that makes sense. I was thinking about the container, but the problem is right here.

 `pkgs` is the best source of truth actually, so why not use it here too.

```suggestion
                                    then { inherit (host.pkgs.stdenv) hostPlatform; }
                                    else { localSystem = host.pkgs.stdenv.hostPlatform; }
```
