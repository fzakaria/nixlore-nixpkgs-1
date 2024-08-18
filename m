From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] containers.*.config.nixpkgs: use `host.pkgs.stdenv.hostPlatform`
Date: Sun, 18 Aug 2024 23:41:17 +0000
Message-ID: <335660.rc1721088997@nixpkgs.nixlore.dev>
In-Reply-To: <335660.patch.79e5dbb26267@nixpkgs.nixlore.dev>
References: <335660@nixpkgs.nixlore.dev> <335660.patch.79e5dbb26267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335660#discussion_r1721088997
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -488,7 +488,9 @@ in
>                        extraConfig = { options, ... }: {
>                          _file = "module at ${__curPos.file}:${toString __curPos.line}";
>                          config = {
> -                          nixpkgs = if options.nixpkgs?hostPlatform && host.options.nixpkgs.hostPlatform.isDefined

Would be nice modernize this for the case where `pkgs` is set.

```diff
-nixpkgs = if options.nixpkgs?hostPlatform && host.options.nixpkgs.hostPlatform.isDefined
+nixpkgs = if options.nixpkgs?hostPlatform && (host.options.nixpkgs.hostPlatform.isDefined || host.options.nixpkgs.pkgs.isDefined)
```

This is not necessary for solving your problem, but using the platform flavored options is more consistent and should allow e.g. to declare a cross compiled container without using `mkForce` in `nixpkgs.*` - just set `buildPlatform`.

Even nicer would be `!host.options.nixpkgs.system.isDefined` but it's not that simple. It's always defined, so it needs to be a `highestPrio` comparison. Also the other ones would need to be checked. It's complicated.
