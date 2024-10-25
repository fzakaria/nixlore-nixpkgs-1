From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sword: fix crossbuild
Date: Fri, 25 Oct 2024 21:13:39 +0000
Message-ID: <350817.rc1817377183@nixpkgs.nixlore.dev>
In-Reply-To: <350817.rc1814130500@nixpkgs.nixlore.dev>
References: <350817@nixpkgs.nixlore.dev> <350817.rc1814130500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350817#discussion_r1817377183
X-GitHub-Login: greg-hellings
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

This was reverted to its long form throughout.
