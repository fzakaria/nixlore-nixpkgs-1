From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpactor: format with nixfmt-rfc-style; simplify shell completion installation
Date: Mon, 12 Aug 2024 11:56:16 +0000
Message-ID: <334118.rc1713620602@nixpkgs.nixlore.dev>
In-Reply-To: <334118.patch.67dc98c20d4e@nixpkgs.nixlore.dev>
References: <334118@nixpkgs.nixlore.dev> <334118.patch.67dc98c20d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334118#discussion_r1713620602
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phpactor/package.nix b/pkgs/by-name/ph/phpactor/package.nix
> @@ -19,13 +20,9 @@ php.buildComposerProject (finalAttrs: {
> [...]
> -  postPatch = ''
> -    patchShebangs bin/phpactor
> -  '';
> -
>    postInstall = ''
>      installShellCompletion --cmd phpactor \
> -      --bash <($out/bin/phpactor completion bash)
> +    --bash <(php $out/bin/phpactor completion bash)

phpactor provides only completion for bash
