From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geist-font: init at 1.1.0
Date: Sat, 25 Nov 2023 11:20:00 +0000
Message-ID: <264285.rc1404851410@nixpkgs.nixlore.dev>
In-Reply-To: <264285.patch.e5d8ef3fa6a2@nixpkgs.nixlore.dev>
References: <264285@nixpkgs.nixlore.dev> <264285.patch.e5d8ef3fa6a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264285#discussion_r1404851410
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geist-font/package.nix b/pkgs/by-name/ge/geist-font/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "vercel";
> +    repo = "geist-font";
> +    rev = version;
> +    hash = "sha256-CQc4f6X2cr+sc8l66jYDhcM7kCgW7mUhCrosZyg+UtU=";
> +  };
> +
> +  postInstall = ''
> +    install -Dm444 packages/next/dist/fonts/geist-{mono,sans}/*.woff2 -t $out/share/fonts/woff2

Looks like at least GNOME doesn't support woff2. Wouldn't it be better to download https://github.com/vercel/geist-font/releases/download/1.0.1/Geist.zip and https://github.com/vercel/geist-font/releases/download/1.0.1/Geist.Mono.zip and then copy OTFs?
