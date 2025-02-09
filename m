From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: fix build with noBrokenSymlinks
Date: Sun, 09 Feb 2025 16:50:24 +0000
Message-ID: <380354.rc1948148025@nixpkgs.nixlore.dev>
In-Reply-To: <380354.patch.2c1b82a882a7@nixpkgs.nixlore.dev>
References: <380354@nixpkgs.nixlore.dev> <380354.patch.2c1b82a882a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380354#discussion_r1948148025
X-GitHub-Login: wolfgangwalther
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

See https://github.com/NixOS/nixpkgs/pull/380532#discussion_r1948146932 for a variant with comment - which I think we need here, too.

Edit: Plus the variant over there, even has a nice check for whether the symlink is dangling or not, IIUC.
