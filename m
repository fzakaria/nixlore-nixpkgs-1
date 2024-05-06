From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: reorganize files
Date: Mon, 06 May 2024 18:07:11 +0000
Message-ID: <309605.rc1591378013@nixpkgs.nixlore.dev>
In-Reply-To: <309605.rc1591326538@nixpkgs.nixlore.dev>
References: <309605@nixpkgs.nixlore.dev> <309605.rc1591326538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309605#discussion_r1591378013
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -46,15 +46,15 @@
>  , fetchpatch
>  }:
>  
> +let
> +  builders = callPackages ../build-support/php/builders { };

I would use plain `import` if we want the nested structure.
