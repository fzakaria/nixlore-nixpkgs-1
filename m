From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sword: fix crossbuild
Date: Thu, 24 Oct 2024 15:55:02 +0000
Message-ID: <350817.rc1815289359@nixpkgs.nixlore.dev>
In-Reply-To: <350817.rc1814130500@nixpkgs.nixlore.dev>
References: <350817@nixpkgs.nixlore.dev> <350817.rc1814130500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350817#discussion_r1815289359
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
> @@ -5,9 +5,16 @@
> [...]
> +  bzip2,
> +  cmake,
>    curl,
> +  xz,
>  }:
>  
> +let
> +  isWindows = stdenv.hostPlatform.isWindows;

It makes few to no sense to use the `isWindows` shortening alias but not using `isUnix`.
