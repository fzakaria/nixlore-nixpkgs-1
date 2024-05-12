From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xairedit: init at 1.8.1
Date: Sun, 12 May 2024 04:59:16 +0000
Message-ID: <310943.rc1597551708@nixpkgs.nixlore.dev>
In-Reply-To: <310943.patch.3e72f824c3c1@nixpkgs.nixlore.dev>
References: <310943@nixpkgs.nixlore.dev> <310943.patch.3e72f824c3c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310943#discussion_r1597551708
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midas/generic.nix b/pkgs/applications/audio/midas/generic.nix
> @@ -12,25 +12,48 @@ stdenv.mkDerivation rec {
> [...]
> +      desktopName = "${brand} ${type} Edit";
> +      categories = [ "AudioVideo" "Audio" ];
> +      startupWMClass = "${type}-Edit";
> +    })
> +  ];
> +
>    installPhase = ''
> +    runHook preInstall

Good catch — that should've always been in there 😅
