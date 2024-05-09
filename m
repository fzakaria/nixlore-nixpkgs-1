From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildsupport/php: add passthru.updateScript
Date: Thu, 09 May 2024 16:14:18 +0000
Message-ID: <310325.rc1595672763@nixpkgs.nixlore.dev>
In-Reply-To: <310325.rc1595613474@nixpkgs.nixlore.dev>
References: <310325@nixpkgs.nixlore.dev> <310325.rc1595613474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310325#discussion_r1595672763
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v1/build-composer-project.nix b/pkgs/build-support/php/builders/v1/build-composer-project.nix
> @@ -89,6 +90,13 @@ let
> [...]
>          });
>  
> +      # Projects providing a lockfile from upstream can be automatically updated.
> +      passthru = previousAttrs.passthru or { } // {
> +        updateScript =
> +          previousAttrs.passthru.updateScript
> +            or (if finalAttrs.composerRepository.composerLock == null then nix-update-script { } else null);
> +      };

This is exactly what I tried before. But I got this comment that explains why it doesn't work:

https://github.com/NixOS/nixpkgs/pull/310293#discussion_r1595292732
