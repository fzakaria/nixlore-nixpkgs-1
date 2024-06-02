From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Sun, 02 Jun 2024 17:45:48 +0000
Message-ID: <298944.rc1623617023@nixpkgs.nixlore.dev>
In-Reply-To: <298944.patch.67b5c21b5853@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev> <298944.patch.67b5c21b5853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#discussion_r1623617023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/ffmpeg.nix b/pkgs/development/web/playwright/ffmpeg.nix
> @@ -0,0 +1,16 @@
> [...]
> +  src = fetchzip {
> +    url = "https://playwright.azureedge.net/builds/ffmpeg/${revision}/ffmpeg-${suffix}.zip";
> +    hash = "sha256-47/7qePyA1OFW4WJAZaKdoa3aJSrLJi9zVsCPYjrCEw=";
> +    stripRoot = false;
> +  };
> +  buildPhase = ''
> +    cp -R . $out
> +  '';

Do we just copy files to out? Then we can save the extra derivation and just use fetchzip
