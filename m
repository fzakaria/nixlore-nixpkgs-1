From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Tue, 28 May 2024 22:11:51 +0000
Message-ID: <314440.rc1617945148@nixpkgs.nixlore.dev>
In-Reply-To: <314440.rc1617726087@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev> <314440.rc1617726087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#discussion_r1617945148
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -0,0 +1,515 @@
> +{ config, lib, pkgs, options, ...  }:

`options` is actually used to fetch the type of an nginx virtualHost.

It's like what's done in some modules in `nixos/modules/services/web-apps/`:
```
type = with types; nullOr (submodule (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }));
```
but without re-importing any file.
