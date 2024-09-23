From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii-data-importer: 1.5.5 -> 1.5.6
Date: Mon, 23 Sep 2024 06:58:41 +0000
Message-ID: <341746.rc1770853832@nixpkgs.nixlore.dev>
In-Reply-To: <341746.rc1770827710@nixpkgs.nixlore.dev>
References: <341746@nixpkgs.nixlore.dev> <341746.rc1770827710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341746#discussion_r1770853832
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii-data-importer/package.nix b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
> @@ -81,6 +81,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      ln -s ${dataDir}/cache $out/bootstrap/cache
>    '';
>  
> +  env.COMPOSER_MIRROR_PATH_REPOS = "1";

I don't think it matters in `mkComposerRepository` because that is not building the `vendor` directory in the final package. It needs to be set in the `composerInstallInstall` hook. However, that would require exposing it as an additional variable for the hook.

Edit: Or if we don't care about exposing that variable, we can just set it permanently within the hook and then forget about it.
