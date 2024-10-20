From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rethink-sans: init at 0-unstable-2023-10-11
Date: Sun, 20 Oct 2024 09:36:31 +0000
Message-ID: <303589.rc1807745300@nixpkgs.nixlore.dev>
In-Reply-To: <303589.patch.7847ad3bc603@nixpkgs.nixlore.dev>
References: <303589@nixpkgs.nixlore.dev> <303589.patch.7847ad3bc603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303589#discussion_r1807745300
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rethink-sans/package.nix b/pkgs/by-name/re/rethink-sans/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "20d5980cd14ce827e82d7fc58d758f7cc5086c91";
> +    hash = "sha256-qoiruy6cSE4Aew3fboYv1lOHDjuFoTMzJqT3xhRkXB8=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 fonts/variable/*.ttf fonts/ttf/*.ttf -t $out/share/fonts/opentype

These are TrueType fonts :sweat_smile: 

```suggestion
    install -Dm644 fonts/variable/*.ttf fonts/ttf/*.ttf -t $out/share/fonts/truetype
```
