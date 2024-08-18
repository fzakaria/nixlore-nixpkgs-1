From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] containers.*.config.nixpkgs: use `host.pkgs.stdenv.hostPlatform`
Date: Sun, 18 Aug 2024 23:52:35 +0000
Message-ID: <335660.rc1721091156@nixpkgs.nixlore.dev>
In-Reply-To: <335660.rc1721067990@nixpkgs.nixlore.dev>
References: <335660@nixpkgs.nixlore.dev> <335660.rc1721067990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335660#discussion_r1721091156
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

That's the goal. I think we had that originally, but it was causing an issue for someone.
That was very early on and the new platform flavored options have proven themselves a bit, so maybe it's time to move all containers over to the new syntax.
That does increase the scope a bit, so I'd recommend to do that in a follow-up.
