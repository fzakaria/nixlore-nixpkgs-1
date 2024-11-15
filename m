From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] space-cadet-pinball: Improve packaging
Date: Fri, 15 Nov 2024 21:56:50 +0000
Message-ID: <354555.rc1844568073@nixpkgs.nixlore.dev>
In-Reply-To: <354555.patch.eadef8f4860c@nixpkgs.nixlore.dev>
References: <354555@nixpkgs.nixlore.dev> <354555.patch.eadef8f4860c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354555#discussion_r1844568073
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/space-cadet-pinball/default.nix b/pkgs/games/space-cadet-pinball/default.nix
> @@ -23,36 +33,52 @@ stdenv.mkDerivation rec {
> [...]
> +    # Change the hardcoded FHS assets path
> +    substituteInPlace SpaceCadetPinball/pch.h \
> +      --replace-fail /usr/share ${placeholder "out"}/share
> +    # Disable building a universal binary on Darwin, otherwise the cc wrapper passing -arch breaks the build
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "arm64;x86_64" ""
> +    runHook postPatch
> +  '';

I think this should just be in `postPatch`
