From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: rewrite stateVersion docs (again), clean up some stateVersion usages (again)
Date: Fri, 27 Oct 2023 09:48:26 +0000
Message-ID: <263744.rc1374335041@nixpkgs.nixlore.dev>
In-Reply-To: <263744.patch.fb1ccc91f74d@nixpkgs.nixlore.dev>
References: <263744@nixpkgs.nixlore.dev> <263744.patch.fb1ccc91f74d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263744#discussion_r1374335041
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -224,12 +224,19 @@ in
> [...]
> +        # This option defines the first version of NixOS you have installed on this particular machine,
> +        # and is used to maintain compatibility with data not managed by NixOS configuration (e.g. databases)
> +        # that was created by applications running on older NixOS versions.
> +        #
> +        # Most users should NEVER change this value after the initial install, for any reason.
> +        #
> +        # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
> +        # so changing it will NOT upgrade your system.

```suggestion
        # so changing it will NOT upgrade your system. Conversely, leaving it unchanged does **not** mean your system is out of date. This value being older than the release of NixOS you are currently using is normal and expected.
```
I feel like this more directly addresses what people often worry about when considering this option. And yes it's redundant, but that's probably a good thing.
