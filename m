From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-grub: init at 1.0.0
Date: Mon, 03 Jun 2024 18:26:46 +0000
Message-ID: <316752.rc1624881217@nixpkgs.nixlore.dev>
In-Reply-To: <316752.rc1624863027@nixpkgs.nixlore.dev>
References: <316752@nixpkgs.nixlore.dev> <316752.rc1624863027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316752#discussion_r1624881217
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-grub/package.nix b/pkgs/by-name/ca/catppuccin-grub/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-/bSolCta8GCZ4lP0u5NVqYQ9Y3ZooYCNdTwORNvR7M0=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/
> +    cp -r ${src}/src/catppuccin-${flavor}-grub-theme/* "$out/"

Yes, `rec` should be removed.
The linked comment above was specifically about the `version` attribute's location. (Whether it should be inside the `let` `in` or inside the derivation)
