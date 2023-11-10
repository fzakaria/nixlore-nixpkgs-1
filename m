From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lkrg: 0.9.5 -> 0.9.7, switch to finalAttrs
Date: Fri, 10 Nov 2023 12:33:56 +0000
Message-ID: <263950.rc1389340949@nixpkgs.nixlore.dev>
In-Reply-To: <263950.rc1383909294@nixpkgs.nixlore.dev>
References: <263950@nixpkgs.nixlore.dev> <263950.rc1383909294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263950#discussion_r1389340949
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lkrg/umh-enforce-0-by-default.patch b/pkgs/os-specific/linux/lkrg/umh-enforce-0-by-default.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/src/p_lkrg_main.c
> ++++ b/src/p_lkrg_main.c
> +@@ -29,7 +29,7 @@ unsigned int pint_enforce = 1;
> + unsigned int pcfi_validate = 2;
> + unsigned int pcfi_enforce = 1;
> + unsigned int umh_validate = 1;
> +-unsigned int umh_enforce = 1;
> ++unsigned int umh_enforce = 0;

@chivay, I talked to @RaitoBezarius and it seems like umh filter will be pointless and mostly problematic with Nix.

We can theoretically patch paths in src but then lkrg would depend on packages like systemd-coredump.

We have 3 options left:
- Patching out umh like I did above and instead relying on nix trustedusers + noexec for everything that isn't /nix/store
- Just bumping the version and let others have to turn off umh manually (It doesn't work correctly from end user perspective anyway, 1st option wins over this imo)
- We take this issue upstream.

If we're going upstream, I think about booting lkrg without umh, list of allowed UMHs would be reported to the interface and then we could switch umh filter on - without option to turn it off
This won't work with `nixos-rebuild switch` if some umh gets updated.
