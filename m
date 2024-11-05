From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marytts: init at 5.2.1-unstable-2024-10-09, nixos/marytts: init
Date: Tue, 05 Nov 2024 12:29:14 +0000
Message-ID: <351933.rc1829269934@nixpkgs.nixlore.dev>
In-Reply-To: <351933.patch.b1b06dcf1492@nixpkgs.nixlore.dev>
References: <351933@nixpkgs.nixlore.dev> <351933.patch.b1b06dcf1492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351933#discussion_r1829269934
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marytts/package.nix b/pkgs/by-name/ma/marytts/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +      --append-flags "marytts.server.Mary"
> +
> +    # We skip the GUI installer since frankly it is a PITA to get to work with a hardened systemd service,
> +    # and the imperative installation paradigm is not ideal either way while using Nix.
> +
> +    runHook postInstall
> +  '';
> +

You have the nixos test but you could add it here `passthru.tests.nixos = nixosTests.marytts;`
