From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-mono: build from source
Date: Mon, 03 Mar 2025 21:13:43 +0000
Message-ID: <349612.rc1978202405@nixpkgs.nixlore.dev>
In-Reply-To: <349612.patch.e6963216a65a@nixpkgs.nixlore.dev>
References: <349612@nixpkgs.nixlore.dev> <349612.patch.e6963216a65a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349612#discussion_r1978202405
X-GitHub-Login: MattSturgeon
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

The upstream README says to run `python scripts/generate_variable_webfonts.py` to build the variable `woof2` fonts.

Is that no longer necessary? Or is this just installing non-variable fonts?

Maybe building the variable fonts should be an optional build step?

I think `fonttools[woff]` is a dependency of that build step though. If that's not packaged, then maybe variable woof2 fonts should just be a TODO item for now.
