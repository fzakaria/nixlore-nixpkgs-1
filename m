From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: rewrite stateVersion docs (again), clean up some stateVersion usages (again)
Date: Fri, 27 Oct 2023 09:40:22 +0000
Message-ID: <263744.rc1374326313@nixpkgs.nixlore.dev>
In-Reply-To: <263744.patch.fb1ccc91f74d@nixpkgs.nixlore.dev>
References: <263744@nixpkgs.nixlore.dev> <263744.patch.fb1ccc91f74d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263744#discussion_r1374326313
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -224,12 +224,19 @@ in
> [...]
> -        # this value at the release version of the first install of this system.
> -        # Before changing this value read the documentation for this option
> -        # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
> +        # This option defines the first version of NixOS you have installed on this particular machine,
> +        # and is used to maintain compatibility with data not managed by NixOS configuration (e.g. databases)
> +        # that was created by applications running on older NixOS versions.
> +        #
> +        # Most users should NEVER change this value after the initial install, for any reason.

```suggestion
        # Most users should NEVER change this value after the initial install, for any reason. Not even when upgrading to a new NixOS release.
```
It's said elsewhere, and should be clear anyway, but people very often assume that a release upgrade is an exception, so I'd like to drive the point home explicitly here.
