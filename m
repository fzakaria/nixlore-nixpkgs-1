From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lkrg: 0.9.5 -> 0.9.7, switch to finalAttrs
Date: Fri, 10 Nov 2023 12:36:13 +0000
Message-ID: <263950.rc1389343134@nixpkgs.nixlore.dev>
In-Reply-To: <263950.rc1383909294@nixpkgs.nixlore.dev>
References: <263950@nixpkgs.nixlore.dev> <263950.rc1383909294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263950#discussion_r1389343134
X-GitHub-Login: RaitoBezarius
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

This filtering module seems to come with a lot of problems, imagine you put in there the Nix store paths and perform an upgrade of NixOS, you need to reload the new kernel module before continuing otherwise all the new usermodehelpers will be broken.
