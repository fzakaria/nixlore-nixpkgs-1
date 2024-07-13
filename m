From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/php: Fix mkComposerRepository example
Date: Sat, 13 Jul 2024 17:02:33 +0000
Message-ID: <326864.rc1676859542@nixpkgs.nixlore.dev>
In-Reply-To: <326864.rc1676859222@nixpkgs.nixlore.dev>
References: <326864@nixpkgs.nixlore.dev> <326864.rc1676859222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326864#discussion_r1676859542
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

They are not, 3eb168da9243989a63dfd4e2c17c52f8c133247b added assertions requiring them to be explicitly specified.
