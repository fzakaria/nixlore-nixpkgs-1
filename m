From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imager: init at 4.4-01
Date: Fri, 21 Feb 2025 11:20:32 +0000
Message-ID: <367248.rc1965317391@nixpkgs.nixlore.dev>
In-Reply-To: <367248.rc1963911181@nixpkgs.nixlore.dev>
References: <367248@nixpkgs.nixlore.dev> <367248.rc1963911181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367248#discussion_r1965317391
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imager/package.nix b/pkgs/by-name/im/imager/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  env.GAG_CPP = lib.optionalString stdenv.hostPlatform.isDarwin "${gfortran.outPath}/bin/cpp";
> +
> +  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin (
> +    with darwin.apple_sdk.frameworks; "-F${CoreFoundation}/Library/Frameworks"
> +  );
> +
> +  configurePhase = ''
> +    substituteInPlace utilities/main/gag-makedepend.pl --replace-fail '/usr/bin/perl' ${lib.getExe perl}

Thanks for the suggestion. Fixed with  d97e9f75fd007de1db8744fcbd47bc4c40cc78f6
