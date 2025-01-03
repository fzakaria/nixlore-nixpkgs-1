From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: fix permissions for some collectors
Date: Fri, 03 Jan 2025 05:07:10 +0000
Message-ID: <340073.rc1901470277@nixpkgs.nixlore.dev>
In-Reply-To: <340073.patch.b4bcec16a007@nixpkgs.nixlore.dev>
References: <340073@nixpkgs.nixlore.dev> <340073.patch.b4bcec16a007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340073#discussion_r1901470277
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -131,6 +138,27 @@ in {
> [...]
>  
> +      extraNdsudoPackages = lib.mkOption {
> +        type = lib.types.listOf lib.types.package;
> +        default = [ ];
> +        description = ''
> +          Extra packages to add to `PATH` to make avaialable to `ndsudo`.
> +          ::: {.warning}
> +          `ndsudo` has SUID priveleges, be careful about packages you list here.

```suggestion
          `ndsudo` has SUID privileges, be careful what packages you list here.
```
