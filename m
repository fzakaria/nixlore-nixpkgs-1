From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-mono: build from source
Date: Mon, 03 Mar 2025 22:14:49 +0000
Message-ID: <349612.rc1978319376@nixpkgs.nixlore.dev>
In-Reply-To: <349612.rc1978202405@nixpkgs.nixlore.dev>
References: <349612@nixpkgs.nixlore.dev> <349612.rc1978202405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349612#discussion_r1978319376
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetbrains-mono/package.nix b/pkgs/by-name/je/jetbrains-mono/package.nix
> @@ -1,29 +1,39 @@
> [...]
>    installPhase = ''
>      runHook preInstall
> -    install -Dm644 -t $out/share/fonts/truetype/ fonts/ttf/*.ttf
> -    install -Dm644 -t $out/share/fonts/truetype/ fonts/variable/*.ttf
> +    install -Dm644 -t "$out/share/fonts/opentype/" fonts/otf/*.otf
> +    install -Dm644 -t "$out/share/fonts/truetype/" fonts/ttf/*.ttf
> +    install -Dm644 -t "$out/share/fonts/truetype/" fonts/variable/*.ttf
> +    install -Dm644 -t "$out/share/fonts/WOFF2/" fonts/webfonts/*.woff2

> Is that no longer necessary?

Quite the opposite, it's _not yet_ necessary — it was added after the latest (by the time of writing) versioned release. I initially included this when writing a derivation for personal use, then removed it.
