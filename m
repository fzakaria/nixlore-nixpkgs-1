From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/php: Fix mkComposerRepository example
Date: Sun, 14 Jul 2024 11:05:07 +0000
Message-ID: <326864.rc1677109762@nixpkgs.nixlore.dev>
In-Reply-To: <326864.rc1676859222@nixpkgs.nixlore.dev>
References: <326864@nixpkgs.nixlore.dev> <326864.rc1676859222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326864#discussion_r1677109762
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/php.section.md b/doc/languages-frameworks/php.section.md
> @@ -283,7 +283,10 @@ in {
>    ];
>  
>    composerRepository = php.mkComposerRepository {
> -    inherit (finalAttrs) src;
> +    inherit (finalAttrs) pname version src;
> +    composerNoDev = true;
> +    composerNoPlugins = true;
> +    composerNoScripts = true;

I think implicit values should be fine for this, we would just have to choose the defaults. Probably either mirror `composer install` to align with expectations, or all `true` since missing things are typically easier to notice than bloat.
