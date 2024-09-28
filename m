From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qubes-vmm-xen: init at 4.19.0-5, qubes-seabios: init at 4.0.2
Date: Sat, 28 Sep 2024 22:50:51 +0000
Message-ID: <341429.rc1779812946@nixpkgs.nixlore.dev>
In-Reply-To: <341429.rc1764655064@nixpkgs.nixlore.dev>
References: <341429@nixpkgs.nixlore.dev> <341429.rc1764655064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341429#discussion_r1779812946
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/qubes/qubes-vmm-xen/default.nix b/pkgs/applications/qubes/qubes-vmm-xen/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +let
> +  pname = "qubes-vmm-xen";
> +  branch = "4.19";
> +  version = "4.19.0";
> +  revision = "3";
> +  latest = true;
> +
> +  xenPatches = import ../../virtualization/xen/generic/patches.nix {

I believe they are allowed, if they can't work with by-name.

And in this case they don't, as they can't receive all the dependencies using arguments.
Maybe it'll be ok if we provide xenPatches in xenPackages pkgset? But we shouldn't reach outside of package using import
