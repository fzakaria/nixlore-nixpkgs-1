From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] psysh: 0.11.21 -> 0.12.3 + build-support/php: update
Date: Fri, 03 May 2024 07:21:37 +0000
Message-ID: <308608.rc1588829162@nixpkgs.nixlore.dev>
In-Reply-To: <308608.patch.7a3eb2e56f65@nixpkgs.nixlore.dev>
References: <308608@nixpkgs.nixlore.dev> <308608.patch.7a3eb2e56f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308608#discussion_r1588829162
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
> @@ -40,7 +40,7 @@ php.buildComposerProject (finalAttrs: {
>        --prefix PATH : ${lib.makeBinPath [ _7zz cacert curl git unzip xz ]}
>    '';
>  
> -  vendorHash = "sha256-dNNV9fTyGyRoGeDV/vBjn0aMgkaUMsrKQv5AOoiYokQ=";
> +  vendorHash = "sha256-4s912b04PTPbK9+suni9uJ2Cx4qDb8CkMLy6y25a1eQ=";

Yeah, this is bad. If we want to not break BC for outside consumers, we would need to introduce `mkComposerRepository2` and `buildComposerProject2`, and deprecate the old one.
