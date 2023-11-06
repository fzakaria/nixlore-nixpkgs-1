From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lkrg: 0.9.5 -> 0.9.7, switch to finalAttrs
Date: Mon, 06 Nov 2023 20:02:07 +0000
Message-ID: <263950.rc1383909294@nixpkgs.nixlore.dev>
In-Reply-To: <263950.patch.bb0a384b6d39@nixpkgs.nixlore.dev>
References: <263950@nixpkgs.nixlore.dev> <263950.patch.bb0a384b6d39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263950#discussion_r1383909294
X-GitHub-Login: chivay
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

To be honest, I'm not a fan of this approach. 

IMO, it should be handled either by setting appropriate kernel parameters during boot or sysctl config.
Patching the module seems like a last resort when nothing else would work.
