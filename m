From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lkrg: 0.9.5 -> 0.9.7, switch to finalAttrs
Date: Fri, 10 Nov 2023 12:39:55 +0000
Message-ID: <263950.rc1389346394@nixpkgs.nixlore.dev>
In-Reply-To: <263950.rc1383909294@nixpkgs.nixlore.dev>
References: <263950@nixpkgs.nixlore.dev> <263950.rc1383909294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263950#discussion_r1389346394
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

I guess since we're going to have secureboot in nixpkgs soon, maybe reporting umhs to the module could be done in initrd which would be signed in an UKI
