From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashspace: init at 2.3.29
Date: Fri, 14 Feb 2025 16:20:11 +0000
Message-ID: <382081.rc1956407317@nixpkgs.nixlore.dev>
In-Reply-To: <382081.patch.c26bf39dfb47@nixpkgs.nixlore.dev>
References: <382081@nixpkgs.nixlore.dev> <382081.patch.c26bf39dfb47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382081#discussion_r1956407317
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashspace/package.nix b/pkgs/by-name/fl/flashspace/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    url = "https://github.com/wojciech-kulik/FlashSpace/releases/download/v${version}/FlashSpace.app.zip";
> +    hash = "sha256-XvEkp9VwJ0twU9pBk+/Ha/rQNmu2CnBjOFpUbAyPf9s=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/Applications/${appName}
> +    mv Contents $out/Applications/${appName}

runHook postInstall
