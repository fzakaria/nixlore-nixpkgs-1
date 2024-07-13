From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-macos: init at 10.15.2-265540
Date: Sat, 13 Jul 2024 10:04:12 +0000
Message-ID: <326770.rc1676800227@nixpkgs.nixlore.dev>
In-Reply-To: <326770.patch.5eefb9fb9ae5@nixpkgs.nixlore.dev>
References: <326770@nixpkgs.nixlore.dev> <326770.patch.5eefb9fb9ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326770#discussion_r1676800227
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telegram-macos/package.nix b/pkgs/by-name/te/telegram-macos/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/Applications
> +    cp -r Telegram.app $out/Applications
> +    runHook postInstall
> +  '';
> +
> +  meta = {

Please add `hydraPlatforms = []`, this prevents Hydra from caching the unpacked application bundle.
