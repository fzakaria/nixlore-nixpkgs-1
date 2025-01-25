From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] echidna 2.2.6 + fix hevm on ghc98
Date: Sat, 25 Jan 2025 11:32:32 +0000
Message-ID: <376526.rc1929526939@nixpkgs.nixlore.dev>
In-Reply-To: <376526.patch.38c5d6a1a752@nixpkgs.nixlore.dev>
References: <376526@nixpkgs.nixlore.dev> <376526.patch.38c5d6a1a752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376526#discussion_r1929526939
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/echidna/package.nix b/pkgs/by-name/ec/echidna/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  postInstall =
> +    with haskellPackages;
> +    lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
> +      remove-references-to -t ${warp.out} "$out/bin/echidna"
> +      remove-references-to -t ${wreq.out} "$out/bin/echidna"
> +    '';
> +
> +  shellHook = "hpack";

This can probably be dropped. It would fail anyways since the source isn't necessarily available when entering `nix-shell -A echidna`.
