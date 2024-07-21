From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-config: init at 0.33.1
Date: Sun, 21 Jul 2024 22:27:08 +0000
Message-ID: <318459.rc1685823436@nixpkgs.nixlore.dev>
In-Reply-To: <318459.rc1632293391@nixpkgs.nixlore.dev>
References: <318459@nixpkgs.nixlore.dev> <318459.rc1632293391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318459#discussion_r1685823436
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make pkg-config
> +    runHook postBuild
> +  '';

Oh yes, try `buildFlags` instead.
