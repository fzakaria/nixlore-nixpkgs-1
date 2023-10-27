From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: rewrite stateVersion docs (again), clean up some stateVersion usages (again)
Date: Fri, 27 Oct 2023 09:59:23 +0000
Message-ID: <263744.rc1374346544@nixpkgs.nixlore.dev>
In-Reply-To: <263744.rc1374328552@nixpkgs.nixlore.dev>
References: <263744@nixpkgs.nixlore.dev> <263744.rc1374328552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263744#discussion_r1374346544
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -121,22 +121,29 @@ in
> [...]
> +        Note that this generally only affects applications that can't upgrade their data automatically -
> +        applications and services supporting automatic migrations will remain on latest versions when
> +        you upgrade.
> +
> +        Most users should **never** change this value after the initial install, for any reason.
> +
> +        This value does **not** affect the Nixpkgs version your packages and OS are pulled from,
> +        so changing it will **not** upgrade your system.

I think it might be more important to say that leaving it unchanged doesn't mean you're out of date, than to say that changing it doesn't upgrade the system. They're essentially the same thing, but what motivates people to change it is usually a fear that they'll somehow be out of date if they don't.
