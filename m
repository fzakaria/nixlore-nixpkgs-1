From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] space-cadet-pinball: Improve packaging
Date: Sat, 16 Nov 2024 08:42:34 +0000
Message-ID: <354555.rc1844938465@nixpkgs.nixlore.dev>
In-Reply-To: <354555.rc1844719677@nixpkgs.nixlore.dev>
References: <354555@nixpkgs.nixlore.dev> <354555.rc1844719677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354555#discussion_r1844938465
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/space-cadet-pinball/package.nix b/pkgs/by-name/sp/space-cadet-pinball/package.nix
> @@ -6,71 +6,77 @@
> [...]
> +    url = "https://archive.org/download/SpaceCadet_Plus95/Space_Cadet.rar";
> +    hash = "sha256-fC+zsR8BY6vXpUkVd6i1jF0IZZxVKVvNi6VWCKT+pA4=";
> +    stripRoot = false;
> +    nativeBuildInputs = [ unrar ];
> +  };
> +  darwinApp = "$out/Applications/SpaceCadetPinball.app/Contents";
> +  assetsDest =
> +    if stdenv.hostPlatform.isDarwin then darwinApp + "/Resources" else "$out/share/SpaceCadetPinball";

`darwinApp` is used both in the definition of `assetsDest` as well as the `installPhase`, while `assetsDest` is used in the `postInstall`, so I can move one of them but not the other. Would it be preferable that I just duplicate the `install` command and make the `postInstall` conditional so I can move the definitions?
