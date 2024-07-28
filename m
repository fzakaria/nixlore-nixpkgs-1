From: "sofiedotcafe" <sofiedotcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] (deprecated) cosmic-player: init at unstable-2024-03-13
Date: Sun, 28 Jul 2024 15:58:05 +0000
Message-ID: <330167.rc1694274354@nixpkgs.nixlore.dev>
In-Reply-To: <330167.rc1694259667@nixpkgs.nixlore.dev>
References: <330167@nixpkgs.nixlore.dev> <330167.rc1694259667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330167#discussion_r1694274354
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +        "sha256-MqzynFCZvzVg9/Ry/zrbH5R6//erlZV+nmQ2St63Wnc=";
> +      "taffy-0.3.11" = "sha256-SCx9GEIJjWdoNVyq+RZAGn0N71qraKZxf9ZWhvyzLaI=";
> +      "winit-0.29.10" = "sha256-ScTII2AzK3SC8MVeASZ9jhVWsEaGrSQ2BnApTxgfxK4=";
> +    };
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace justfile --replace '#!/usr/bin/env' "#!$(command -v env)"

Oh wups....

Do you mean like replacing the prefix with the correct one? Doesn't ```"--set prefix ${placeholder "out"}"``` on line 65 already do that?
