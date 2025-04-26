From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Sat, 26 Apr 2025 16:19:11 +0000
Message-ID: <387173.rc2061456409@nixpkgs.nixlore.dev>
In-Reply-To: <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev> <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#discussion_r2061456409
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -1486,6 +1494,100 @@ The environment in the image doesn't match `nix-shell` or `nix-build` exactly, a
> [...]
> +  If set to `null`, some convenience contents are included:
> +
> +  - `/bin/sh`
> +    - Symlink to `${bashInteractive}/bin/bash`.
> +  - `/usr/bin/env`
> +    - Symlink to `${coreutils}/bin/env`.
> +
> +  _Default value:_ `null`.

How is the list of paths handled?
Is it like multiple `ADD`s, or does it produce a link farm and add that? Or is it always a link farm?
