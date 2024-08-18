From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] containers.*.config.nixpkgs: use `host.pkgs.stdenv.hostPlatform`
Date: Sun, 18 Aug 2024 21:44:09 +0000
Message-ID: <335660.rc1721067990@nixpkgs.nixlore.dev>
In-Reply-To: <335660.patch.79e5dbb26267@nixpkgs.nixlore.dev>
References: <335660@nixpkgs.nixlore.dev> <335660.patch.79e5dbb26267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335660#discussion_r1721067990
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

These lines were supposed to be a complete config (and a modern one if the host has `hostPlatform`).
The error you're getting originates from the `nixpkgs.system` default, in the container by the looks of it.
What if we did:

```suggestion
                                    then { inherit (host.config.nixpkgs) hostPlatform; }
                                    else { inherit (host.config.nixpkgs) localSystem;
                                              inherit (host.config.nixpkgs.localSystem) system; }
```

Would that solve the problem?

It doesn't solve the problem that `nixpkgs.system` is read by something, which could be considered a root cause. That something should probably use `pkgs.hostPlatform` or `pkgs.hostPlatform.system` instead, and the error message should describe that possibility.
