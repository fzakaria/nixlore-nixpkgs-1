From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inter-nerdfont: init at 4.0
Date: Mon, 29 Jul 2024 01:06:51 +0000
Message-ID: <330752.rc1694396732@nixpkgs.nixlore.dev>
In-Reply-To: <330752.patch.839887d881b8@nixpkgs.nixlore.dev>
References: <330752@nixpkgs.nixlore.dev> <330752.patch.839887d881b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330752#discussion_r1694396732
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inter-nerdfont/package.nix b/pkgs/by-name/in/inter-nerdfont/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm444 'Inter Nerd Font.ttc' $out/share/fonts/truetype/InterNerdFont.ttc
> +    cp *.ttf $out/share/fonts/truetype
> +    runHook postInstall
> +  '';
> +
> +  buildInputs = [

I'm changing this to `nativeBuildInputs` as these are binaries not meant to end up in the runtime closure.
