From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] affine: 0.18.1 -> 0.19.6
Date: Sat, 01 Feb 2025 10:03:52 +0000
Message-ID: <376156.rc1938243939@nixpkgs.nixlore.dev>
In-Reply-To: <376156.rc1938237242@nixpkgs.nixlore.dev>
References: <376156@nixpkgs.nixlore.dev> <376156.rc1938237242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376156#discussion_r1938243939
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
> @@ -35,212 +36,208 @@ let
> [...]
> +    ''
> +      runHook preConfigurePhase
> +
> +      export CI=1
> +
> +      # cargo config
> +      mkdir -p .cargo
> +      cat $cargoDeps/.cargo/config.toml >> .cargo/config.toml

I'm not sure. What I do know is that cargo will certainly read `~/.cargo/config.toml` for all cargo invocations, so it seems the safer option. Maybe either way works.
