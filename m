From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karakeep: changing cache dir location away from nix store
Date: Thu, 05 Mar 2026 15:33:21 +0000
Message-ID: <416531.rc2890739844@nixpkgs.nixlore.dev>
In-Reply-To: <416531.rc2258250952@nixpkgs.nixlore.dev>
References: <416531@nixpkgs.nixlore.dev> <416531.rc2258250952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416531#discussion_r2890739844
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
> @@ -119,6 +119,14 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  postInstall = ''
> +    # provide a environment variable to override the cache directory
> +    # https://github.com/vercel/next.js/discussions/58864
> +    # solution copied from nextjs-ollama-llm-ui
> +    substituteInPlace $out/lib/karakeep/apps/web/.next/standalone/node_modules/next/dist/server/image-optimizer.js \

I wrote added a patch that runs preInstall on the build .next site. Ideally we should patch this before pnpm.fetchDeps. We could do this by patching package.json to instruct pnpm to apply a patch to next, but that feels a bit involved?
