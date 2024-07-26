From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgssglue: 0.4 -> 0.9; build from source
Date: Fri, 26 Jul 2024 18:43:56 +0000
Message-ID: <330095.rc1693464110@nixpkgs.nixlore.dev>
In-Reply-To: <330095.patch.d265ac739de5@nixpkgs.nixlore.dev>
References: <330095@nixpkgs.nixlore.dev> <330095.patch.d265ac739de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330095#discussion_r1693464110
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgssglue/default.nix b/pkgs/development/libraries/libgssglue/default.nix
> @@ -1,14 +1,26 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "gsasl";
> +    repo = "libgssglue";
> +    rev = "tags/libgssglue-${finalAttrs.version}";
> +    hash = "sha256-p9dujLklv2ZC1YA1gKGCRJf9EvF3stv5v4Z/5m1nSeM=";
>    };
>  
> +  preConfigure = "touch ChangeLog";

looks like preConfigure happends after the check for if ChangeLog exists, sorry for the wrong info before,

Could you please move `touch ChangeLog` to the `postPatch` section as that runs before the check for the changelog is run.
