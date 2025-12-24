From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.6.1, nixos/turborepo-remote-cache: init
Date: Wed, 24 Dec 2025 20:35:10 +0000
Message-ID: <405218.rc2646236409@nixpkgs.nixlore.dev>
In-Reply-To: <405218.patch.bd3fc6d18645@nixpkgs.nixlore.dev>
References: <405218@nixpkgs.nixlore.dev> <405218.patch.bd3fc6d18645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405218#discussion_r2646236409
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +    makeWrapper "${lib.getExe nodejs}" "$out/bin/turborepo-remote-cache" \
> +      --add-flags "--enable-source-maps" \
> +      --add-flags "$out/lib/node_modules/turborepo-remote-cache/dist/index.js"
> +
> +    runHook postInstall
> +  '';
> +

This could use `passthru.tests = { inherit (nixosTests) turborepo-remote-cache; }`
