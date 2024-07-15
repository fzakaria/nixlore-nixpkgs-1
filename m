From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-macos: init at 10.15.2-265540
Date: Mon, 15 Jul 2024 07:05:31 +0000
Message-ID: <326770.rc1677390107@nixpkgs.nixlore.dev>
In-Reply-To: <326770.rc1676800227@nixpkgs.nixlore.dev>
References: <326770@nixpkgs.nixlore.dev> <326770.rc1676800227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326770#discussion_r1677390107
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

I'm not sure why @SuperSandro2000 doesn't like setting hydraPlatforms empty, an explanation might be enligtening.

It's not about the license being redistributable or not. As you point out, unfree licensed software is already not built and cached by Hydra. It's about not wasting Hydra cycles on fetching and unpacking an upstream archive to then repack it into a NAR and take up binary cache space basically forever under the current retention policy. Cache sponsorship is contingent on keeping growth under control and this is an incredibly easy way to do so.

Keep in mind that Hydra wouldn't cache this per upstream version (and old versions of chat apps tend to not be supported by the client-server protocols for all that long anyway) but per version, per stdenv, per gnused...
