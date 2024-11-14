From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 16:59:16 +0000
Message-ID: <355785.rc1842591982@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1842572654@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1842572654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842591982
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/package.nix b/pkgs/by-name/po/porn-vault/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  ffmpeg,
> +  imagemagick,
> +  writeShellScript,
> +  makeWrapper,
> +  autoPatchelfHook,
> +}:
> +let
> +  izzy = rustPlatform.buildRustPackage rec {

Nah. Izzy is made by the porn-vault dev and only used by porn-vault. Additionally, izzy is archived and will be deprecated on the next Porn-Vault version.
Having it on a separate derivation would not only not make sense, but would also make it a pain in the ass to remove it in just a few months when it’s ditched. :c
