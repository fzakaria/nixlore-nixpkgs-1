From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stylelint-lsp: fix build with noBrokenSymlinks
Date: Sun, 09 Feb 2025 16:51:28 +0000
Message-ID: <380319.rc1948148159@nixpkgs.nixlore.dev>
In-Reply-To: <380319.patch.1ad46f797d35@nixpkgs.nixlore.dev>
References: <380319@nixpkgs.nixlore.dev> <380319.patch.1ad46f797d35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380319#discussion_r1948148159
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stylelint-lsp/package.nix b/pkgs/by-name/st/stylelint-lsp/package.nix
> @@ -44,6 +44,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      pnpm --ignore-scripts prune --prod
>      rm -rf node_modules/.pnpm/typescript*
>      find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
> +    find node_modules -xtype l -delete

See https://github.com/NixOS/nixpkgs/pull/380354/files#r1948148025
