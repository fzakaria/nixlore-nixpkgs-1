From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: fix build with noBrokenSymlinks
Date: Sun, 09 Feb 2025 17:33:54 +0000
Message-ID: <380354.rc1948155563@nixpkgs.nixlore.dev>
In-Reply-To: <380354.rc1948148025@nixpkgs.nixlore.dev>
References: <380354@nixpkgs.nixlore.dev> <380354.rc1948148025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380354#discussion_r1948155563
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -73,6 +73,8 @@ stdenv.mkDerivation (finalAttrs: {
>      pnpm --ignore-scripts prune --prod
>      find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
>      rm -rf node_modules/.pnpm/{typescript*,prettier*}
> +    shopt -s globstar
> +    find node_modules packages/**/node_modules -xtype l -delete

Good to know there's an upstream issue for it, thanks!
