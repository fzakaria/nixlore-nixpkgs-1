From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Mon, 23 Sep 2024 21:40:12 +0000
Message-ID: <339059.rc1772197582@nixpkgs.nixlore.dev>
In-Reply-To: <339059.patch.fcea60c49c23@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev> <339059.patch.fcea60c49c23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#discussion_r1772197582
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +  postInstall = ''
> +    FAV=$out/app/data/flutter_assets/assets/icons/auth-icon.png
> +    ICO=$out/share/icons
> +
> +    install -D $FAV $ICO/ente-auth.png
> +    for size in 24 32 42 64 128 256 512; do
> +      D=$ICO/hicolor/''${s}x''${s}/apps

```suggestion
      D=$ICO/hicolor/''${size}x''${size}/apps
```
Fixes `share/icons/hicolor/x/apps/ente-auth.png`
