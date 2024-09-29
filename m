From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unnamed-sdvx-clone: init at 0.6.0
Date: Sun, 29 Sep 2024 17:02:37 +0000
Message-ID: <345325.rc1780088684@nixpkgs.nixlore.dev>
In-Reply-To: <345325.patch.f3b448bfe5b3@nixpkgs.nixlore.dev>
References: <345325@nixpkgs.nixlore.dev> <345325.patch.f3b448bfe5b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345325#discussion_r1780088684
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unnamed-sdvx-clone/package.nix b/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    substituteAll $wrapperScript/bin/usc-game-wrapped $out/bin/usc-game-wrapped
> +    chmod +x $out/bin/usc-game-wrapped
> +    mkdir $out/share
> +    ln -s "$desktopItem/share/applications" "$out/share/"

nit: use the `desktopItems` attribute and put `copyDesktopItems` into `nativeBuildInputs` instead of copying the desktop item manually
