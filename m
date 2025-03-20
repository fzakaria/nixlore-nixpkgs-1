From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sops: remove hardcoded golang version
Date: Thu, 20 Mar 2025 21:36:11 +0000
Message-ID: <391675.rc2006488910@nixpkgs.nixlore.dev>
In-Reply-To: <391675.patch.513912e21b85@nixpkgs.nixlore.dev>
References: <391675@nixpkgs.nixlore.dev> <391675.patch.513912e21b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391675#discussion_r2006488910
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sops/package.nix b/pkgs/by-name/so/sops/package.nix
> @@ -5,8 +5,11 @@
>    installShellFiles,
>    versionCheckHook,
>    nix-update-script,
> +  go_1_22,
>  }:
> -
> +let
> +  go = go_1_22;

It would be even better `buildGo122Module` somehow exposes this so the extra steps would not be needed. I didn't figure out how to do it.
