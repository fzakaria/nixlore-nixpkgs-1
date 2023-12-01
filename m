From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shotcut: 21.09.20 -> 23.11.29
Date: Fri, 01 Dec 2023 18:54:40 +0000
Message-ID: <269444.rc1412467632@nixpkgs.nixlore.dev>
In-Reply-To: <269444.patch.66f8bb337ade@nixpkgs.nixlore.dev>
References: <269444@nixpkgs.nixlore.dev> <269444.patch.66f8bb337ade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269444#discussion_r1412467632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
> @@ -1,78 +1,71 @@
> [...]
> -    "SHOTCUT_VERSION=${version}"
> -    "DEFINES+=SHOTCUT_NOUPGRADE"
> +  env.NIX_CFLAGS_COMPILE = "-DSHOTCUT_NOUPGRADE";
> +  cmakeFlags = [
> +    "-DSHOTCUT_VERSION=${version}"
>    ];
>  
>    prePatch = ''

This breaks patches and should be done in postPatch. Also why are those not patches? That would make silent breakages way less likely.
