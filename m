From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii-data-importer: 1.5.5 -> 1.5.6
Date: Mon, 23 Sep 2024 06:44:43 +0000
Message-ID: <341746.rc1770839158@nixpkgs.nixlore.dev>
In-Reply-To: <341746.rc1770827710@nixpkgs.nixlore.dev>
References: <341746@nixpkgs.nixlore.dev> <341746.rc1770827710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341746#discussion_r1770839158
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

Thing is that it is set by default in `buildComposerProject`. But if we don't use it it has to be set by us.
