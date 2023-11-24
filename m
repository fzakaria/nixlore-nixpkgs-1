From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_1: init at 2.1.13
Date: Fri, 24 Nov 2023 14:14:54 +0000
Message-ID: <269452.rc1404397807@nixpkgs.nixlore.dev>
In-Reply-To: <269452.patch.b026c45bf62b@nixpkgs.nixlore.dev>
References: <269452@nixpkgs.nixlore.dev> <269452.patch.b026c45bf62b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269452#discussion_r1404397807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -1,222 +1,242 @@
> [...]
> +  let
> +    inherit (lib) any optionalString optionals optional makeBinPath versionAtLeast;
> +
> +    smartmon = smartmontools.override { inherit enableMail; };
> +
> +    buildKernel = any (n: n == configFile) [ "kernel" "all" ];
> +    buildUser = any (n: n == configFile) [ "user" "all" ];
> +    is22Series = versionAtLeast version "2.2.0";

```suggestion
    isAtLeast22Series = versionAtLeast version "2.2.0";
```

Since this is only used in two conditions below, we might as well use if then else to make the intent clear.
