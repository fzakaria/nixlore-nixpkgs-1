From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Fri, 27 Dec 2024 06:24:04 +0000
Message-ID: <368017.rc1898293725@nixpkgs.nixlore.dev>
In-Reply-To: <368017.patch.8999ddeb1af4@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.patch.8999ddeb1af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1898293725
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengamepadui/package.nix b/pkgs/by-name/op/opengamepadui/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    make install PREFIX=$out
> +
> +    # The Godot binary looks in "../lib" for gdextensions
> +    mkdir -p $out/share/lib
> +    mv $out/share/opengamepadui/*.so $out/share/lib

Could be postInstall, with `installFlags = [ "PREFIX=${placeholder "out"}" ];` (makeFlags works too)
