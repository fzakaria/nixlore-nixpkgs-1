From: "ben-lemasurier" <ben-lemasurier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polybar-pulseaudio-control: init at 3.1.1
Date: Thu, 07 Dec 2023 00:03:59 +0000
Message-ID: <272565.rc1418143122@nixpkgs.nixlore.dev>
In-Reply-To: <272565.rc1418129211@nixpkgs.nixlore.dev>
References: <272565@nixpkgs.nixlore.dev> <272565.rc1418129211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272565#discussion_r1418143122
X-GitHub-Login: ben-lemasurier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polybar-pulseaudio-control/package.nix b/pkgs/by-name/po/polybar-pulseaudio-control/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mv pulseaudio-control.bash pulseaudio-control
> +    install -Dm755 pulseaudio-control -t $out/bin
> +    wrapProgram "$out/bin/pulseaudio-control" \
> +      --prefix PATH : "$out/bin:${lib.makeBinPath [ bash coreutils gawk pulseaudio ]}"

good catch, updated.
