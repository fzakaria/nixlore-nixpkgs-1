From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pkgsMusl.audit: fix build
Date: Wed, 26 Jun 2024 11:23:31 +0000
Message-ID: <322624.rc1654634112@nixpkgs.nixlore.dev>
In-Reply-To: <322624.rc1654623969@nixpkgs.nixlore.dev>
References: <322624@nixpkgs.nixlore.dev> <322624.rc1654623969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322624#discussion_r1654634112
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -23,6 +24,19 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-v0ItQSard6kqTDrDneVHPyeNw941ck0lGKSMe+FdVNg=";
>    };
>  
> +  patches = lib.optionals (!stdenv.hostPlatform.isGnu) [

Yes! Thanks for noticing.
