From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Thu, 15 Feb 2024 21:36:43 +0000
Message-ID: <287852.rc1491699528@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc1491441379@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc1491441379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1491699528
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/wrapper.nix b/pkgs/development/compilers/factor-lang/wrapper.nix
> @@ -0,0 +1,143 @@
> [...]
> +
> +    # Emacs fuel expects the image being named `factor.image` in the factor base dir
> +    (cd $out/lib/factor; ln -s .factor-wrapped.image factor.image)
> +    runHook postInstall
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckInput = [ gnugrep coreutils ];

Done. Were needed during development.
