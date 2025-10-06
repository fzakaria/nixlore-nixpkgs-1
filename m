From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anarch: fix and enable strictDeps build
Date: Mon, 06 Oct 2025 14:41:51 +0000
Message-ID: <412487.rc2406739674@nixpkgs.nixlore.dev>
In-Reply-To: <412487.rc2118166154@nixpkgs.nixlore.dev>
References: <412487@nixpkgs.nixlore.dev> <412487.rc2118166154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412487#discussion_r2406739674
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anarch/package.nix b/pkgs/by-name/an/anarch/package.nix
> @@ -17,6 +17,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-KmuJruzQRFunhwUGz3bHhXgtD2m4+5Vk0n7xhzVBMWs=";
>    };
>  
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    SDL2

You're right, thanks for explaining.

TIL that dev outputs of `buildInputs` [use build machine shebangs](https://github.com/NixOS/nixpkgs/blob/2f39ef8220975e4d3f1545ea1fdb19033feb8cc9/pkgs/build-support/setup-hooks/patch-shebangs.sh#L163). This was unclear to me beforehand.
