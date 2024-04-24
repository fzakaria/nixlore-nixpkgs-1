From: "jlbribeiro" <jlbribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feishin: fix darwin builds
Date: Wed, 24 Apr 2024 22:27:50 +0000
Message-ID: <305344.rc1578591768@nixpkgs.nixlore.dev>
In-Reply-To: <305344.rc1577333880@nixpkgs.nixlore.dev>
References: <305344@nixpkgs.nixlore.dev> <305344.rc1577333880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305344#discussion_r1578591768
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/feishin/default.nix b/pkgs/applications/audio/feishin/default.nix
> @@ -68,36 +77,58 @@ buildNpmPackage {
> [...]
> +    ${
> +      if stdenv.isDarwin then
> +        ''
> +          mkdir -p $out/{Applications,bin}
> +          cp -r release/build/**/Feishin.app $out/Applications/
> +          makeWrapper $out/Applications/Feishin.app/Contents/MacOS/Feishin $out/bin/feishin
> +        ''
> +      else

Thank you @wegank for your review; I did question which "version" to choose. Should be resolved now, hopefully.

(**[Delta since your review](https://github.com/NixOS/nixpkgs/compare/4cf8fc315b13b2be34a72088140a25b274ff7d95..dd60d95170d98a38d147c44e621210d6dbc3b77a)**)
