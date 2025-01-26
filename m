From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: fix some substituteAll / replace with replaceVars
Date: Sun, 26 Jan 2025 16:13:50 +0000
Message-ID: <376792.rc1929811014@nixpkgs.nixlore.dev>
In-Reply-To: <376792.patch.6cbf845dcb3e@nixpkgs.nixlore.dev>
References: <376792@nixpkgs.nixlore.dev> <376792.patch.6cbf845dcb3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376792#discussion_r1929811014
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/oh-my-fish/package.nix b/pkgs/by-name/oh/oh-my-fish/package.nix
> @@ -38,14 +38,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      substituteAll {
> -        name = "omf-install";
> -        src = ./omf-install;
> -        omf = placeholder "out";
> +      replaceVars ./omf-install {
>          inherit fish runtimeShell;
>        }
>      } $out/bin/omf-install

forgot to set `omf = null;` here.
