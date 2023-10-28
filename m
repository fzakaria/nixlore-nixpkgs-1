From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: rewrite stateVersion docs (again), clean up some stateVersion usages (again)
Date: Sat, 28 Oct 2023 01:22:25 +0000
Message-ID: <263744.rc1375141252@nixpkgs.nixlore.dev>
In-Reply-To: <263744.patch.424b0cefa44c@nixpkgs.nixlore.dev>
References: <263744@nixpkgs.nixlore.dev> <263744.patch.424b0cefa44c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263744#discussion_r1375141252
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -121,22 +121,33 @@ in
> [...]
> +        upgraded to version XX.YY+1, which ships AwesomeDB version N+1, the existing databases
> +        may no longer be compatible, causing applications to fail, or even leading to data loss.
> +
> +        The `stateVersion` mechanism avoids this situation by making the default version of such packages
> +        conditional on the first version of NixOS you've installed (encoded in `stateVersion`), instead of
> +        simply always using the latest one.
> +
> +        Note that this generally only affects applications that can't upgrade their data automatically -

Even if an application can upgrade automatically its data, often it can not downgrade the data, making rollbacks obsolete. I understood  `stateVersion` also as a warning to make sure I create backups otherwise I would not be able to rollback.
