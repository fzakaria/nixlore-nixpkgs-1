From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php83Packages.composer: 2.8.4 -> 2.8.5
Date: Tue, 21 Jan 2025 21:47:32 +0000
Message-ID: <375639.rc1924405456@nixpkgs.nixlore.dev>
In-Reply-To: <375639.patch.23ad04a4e460@nixpkgs.nixlore.dev>
References: <375639@nixpkgs.nixlore.dev> <375639.patch.23ad04a4e460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375639#discussion_r1924405456
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
> @@ -33,27 +33,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>  
>    buildInputs = [ php ];
>  
>    vendor = stdenvNoCC.mkDerivation {
>      pname = "${finalAttrs.pname}-vendor";
>  
> -    inherit (finalAttrs) src version patches;
> +    inherit (finalAttrs) src version;

Could we leave patches so we don't forget about it in future?
