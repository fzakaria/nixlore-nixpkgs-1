From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xen: nuke, move to by-name.
Date: Sat, 28 Sep 2024 23:04:47 +0000
Message-ID: <345192.rc1779814587@nixpkgs.nixlore.dev>
In-Reply-To: <345192.patch.f5e6e7ac2acd@nixpkgs.nixlore.dev>
References: <345192@nixpkgs.nixlore.dev> <345192.patch.f5e6e7ac2acd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345192#discussion_r1779814587
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34021,10 +34021,18 @@ with pkgs;
> [...]
>  
> -  xenPackages = recurseIntoAttrs (callPackage ../applications/virtualization/xen/packages.nix {});
> -
> -  xen = xenPackages.xen_4_19;
> -  xen-slim = xenPackages.xen_4_19-slim;
> +  buildXenPackage = callPackage ../build-support/xen { };
> +
> +  inherit (callPackages ../by-name/xe/xen { })

You shouldn't directly import by-name packages

`inherit (pkgs.xen) xen_4_19 ...;`

Might work, but I don't think we want that.
As I can see, by-name is somehow supposed to work with pkgsets, but I can't figure out how.
