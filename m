From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: fix build with noBrokenSymlinks
Date: Sun, 09 Feb 2025 17:35:40 +0000
Message-ID: <380354.rc1948155844@nixpkgs.nixlore.dev>
In-Reply-To: <380354.rc1948148025@nixpkgs.nixlore.dev>
References: <380354@nixpkgs.nixlore.dev> <380354.rc1948148025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380354#discussion_r1948155844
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

> Plus the variant over there, even has a nice check for whether the symlink is dangling or not, IIUC.

I don't think that's necessary, this command only deletes dangling symlinks, it keeps working symlinks intact.
