From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: rewrite stateVersion docs (again), clean up some stateVersion usages (again)
Date: Fri, 27 Oct 2023 09:42:23 +0000
Message-ID: <263744.rc1374328552@nixpkgs.nixlore.dev>
In-Reply-To: <263744.patch.424b0cefa44c@nixpkgs.nixlore.dev>
References: <263744@nixpkgs.nixlore.dev> <263744.patch.424b0cefa44c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263744#discussion_r1374328552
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

```suggestion
        so changing it will **not** upgrade your system. Conversely, leaving it unchanged does **not** mean your system is out of date. This value being older than the release of NixOS you are currently using is normal and expected.
```
Same reasoning as above.
