From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardopc: init at 2021-08-28
Date: Sun, 04 Feb 2024 03:58:58 +0000
Message-ID: <285376.rc1477172850@nixpkgs.nixlore.dev>
In-Reply-To: <285376.patch.e656d2286aac@nixpkgs.nixlore.dev>
References: <285376@nixpkgs.nixlore.dev> <285376.patch.e656d2286aac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285376#discussion_r1477172850
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ardopc/package.nix b/pkgs/by-name/ar/ardopc/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    hash = "sha256-OUw9spFTsQLnsXksbfl3wD2NyY40JTyvlvONEIeZyWo=";
> +  };
> +
> +  sourceRoot = "${finalAttrs.src.name}/ARDOPC";
> +
> +  installPhase = ''
> +    install -D ardopc $out/bin/ardopc
> +  '';

Can you move this after buildInputs and nativeBuildInputs?

Also it would be nice to  `runHook preInstall` and `runHook postInstall`
