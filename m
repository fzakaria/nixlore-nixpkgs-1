From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: add more `passthru` attributes
Date: Fri, 19 Apr 2024 08:46:50 +0000
Message-ID: <305256.rc1572045148@nixpkgs.nixlore.dev>
In-Reply-To: <305256.patch.d223bbccbef7@nixpkgs.nixlore.dev>
References: <305256@nixpkgs.nixlore.dev> <305256.patch.d223bbccbef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305256#discussion_r1572045148
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
> @@ -73,6 +73,11 @@ let
>          composerStrictValidation = previousAttrs.composerStrictValidation or true;
>        };
>  
> +      passthru = (previousAttrs.passthru or {}) // {
> +        php = phpDrv;
> +        vendor = finalAttrs.composerRepository;

Why not just use `composerRepository` attribute directly instead of duplicating it in `passthru`?
