From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] build-support/php: init `buildComposerProject2` and `mkComposerRepository2`
Date: Thu, 23 May 2024 11:16:11 +0000
Message-ID: <308059.rc1611493537@nixpkgs.nixlore.dev>
In-Reply-To: <308059.patch.56ab77b1c4de@nixpkgs.nixlore.dev>
References: <308059@nixpkgs.nixlore.dev> <308059.patch.56ab77b1c4de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308059#discussion_r1611493537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/psysh/default.nix b/pkgs/development/php-packages/psysh/default.nix
> @@ -1,22 +1,52 @@
> [...]
> +in
> +php.buildComposerProject2 (finalAttrs: {
> +  inherit
> +    pname
> +    version
> +    composerLock
> +    src
> +    ;

If we just inherit everything, it is a bit cleaner to just write it directly here and use finalAttrs to get the variables into mkComposerVendor
