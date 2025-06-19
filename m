From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bash-language-server: 5.4.0 -> 5.6.0, make reproducible
Date: Thu, 19 Jun 2025 12:51:42 +0000
Message-ID: <418130.rc2156957118@nixpkgs.nixlore.dev>
In-Reply-To: <418130.rc2156736950@nixpkgs.nixlore.dev>
References: <418130@nixpkgs.nixlore.dev> <418130.rc2156736950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418130#discussion_r2156957118
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bash-language-server/package.nix b/pkgs/by-name/ba/bash-language-server/package.nix
> @@ -45,19 +45,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      runHook preInstall
>  
> -    pnpm --offline \
> -      --frozen-lockfile --ignore-script \
> -      --filter=bash-language-server \
> -      deploy --prod $out/lib/bash-language-server
> +    mkdir -p $out/{bin,lib/bash-language-server}
> +    cp -r {node_modules,server} $out/lib/bash-language-server/

All pnpm packages that use `pnpm_9` or higher use some of this "ad-hoc" copying instead of `deploy`. Some examples are: etherpad-lite, n8n, tailwindcss-language-server

Yes, documenting it would be amazing, or even putting parts of it in the config hook, but the best would be solving it upstream so we can use `deploy`, I'll hope to find some time for it, feel free to open a tracking issue for now :)
