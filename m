From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: restore darwin support
Date: Sun, 04 May 2025 09:20:56 +0000
Message-ID: <403993.rc2072565968@nixpkgs.nixlore.dev>
In-Reply-To: <403993.patch.a9ebf4d4cd6e@nixpkgs.nixlore.dev>
References: <403993@nixpkgs.nixlore.dev> <403993.patch.a9ebf4d4cd6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403993#discussion_r2072565968
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -34,13 +64,22 @@ let
> [...]
> +        ''
> +      else
> +        ''
> +          runHook preInstall
> +          mkdir -p $out/Applications
> +          cp -R *.app $out/Applications/
> +          runHook postInstall
> +        '';

Previous darwin version had a program `$out/bin/zoom`, created by `makeWrapper`.  Suggestion: Should we reinstate it?
