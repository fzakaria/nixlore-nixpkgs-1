From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Mon, 21 Oct 2024 23:16:02 +0000
Message-ID: <342365.rc1809647052@nixpkgs.nixlore.dev>
In-Reply-To: <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1809647052
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,320 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +  };
> +
> +  ocgcore = stdenv.mkDerivation rec {
> +    pname = "ygopro-core";
> +    version = deps.ocgcore-rev;

Similar note here, except that this follows our version guideline even less than `irrlicht-edopro` - `"4a872ad7686e0d00ee4c1c051e90fc07c40613d4"`.

Currently this points at https://github.com/edo9300/ygopro-core/commit/4a872ad7686e0d00ee4c1c051e90fc07c40613d4, which would be `9.1-unstable-2022-09-15`. [There was a release 2 days after that commit](https://github.com/edo9300/ygopro-core/releases/tag/v10.0) which would make it a clean `10.0`, but dunno if they didn't bump to that on purpose (maybe worth a ping upstream?).
