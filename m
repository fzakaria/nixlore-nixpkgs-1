From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: rewrite stateVersion docs (again), clean up some stateVersion usages (again)
Date: Fri, 27 Oct 2023 09:33:33 +0000
Message-ID: <263744.rc1374319078@nixpkgs.nixlore.dev>
In-Reply-To: <263744.rc1374305821@nixpkgs.nixlore.dev>
References: <263744@nixpkgs.nixlore.dev> <263744.rc1374305821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263744#discussion_r1374319078
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -121,22 +121,29 @@ in
> [...]
> -        by this option.
> +        This option defines the first version of NixOS you have installed on this particular machine,
> +        and is used to maintain compatibility with data not managed by NixOS configuration (e.g. databases)
> +        that was created by applications running on older NixOS versions.
> +
> +        For example, if NixOS version XX.YY ships with AwesomeDB version N by default, and is then
> +        upgraded to version XX.YY+1, which ships AwesomeDB version N+1, the existing databases
> +        may no longer be compatible, causing applications to fail, or even data loss.

```suggestion
        may no longer be compatible, causing applications to fail, or even lead to data loss.
```

Without an active verb the second part does not mesh with the first.
