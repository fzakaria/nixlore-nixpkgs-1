From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Changes to build GHC 9.8 (and HLS) on `aarch64-darwin`
Date: Tue, 12 Dec 2023 12:16:46 +0000
Message-ID: <273710.rc1423909397@nixpkgs.nixlore.dev>
In-Reply-To: <273710.patch.c238ff1fff06@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev> <273710.patch.c238ff1fff06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710#discussion_r1423909397
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
> @@ -48,27 +49,119 @@ self: super: {
> [...]
> +      rev = "d480fb057c5387251b8cfdeb3666b24087811219";
> +      sha256 = "1f2q5p9nh4ccyrkc2fx6xjiq8v15i6myf01ajcw541dqc8z5aiw0";
> +    };
> +    editedCabalFile = null;
> +    license = pkgs.lib.licenses.bsd2;
> +  }) super.double-conversion;
> +
> +  # Tests fail due to the newly-built fourmolu not being in PATH

You can allow this by adding an additional override like this for `fourmolu_0_14_1_0` in `configuration-nix.nix`:

https://github.com/NixOS/nixpkgs/blob/55ca7939944136731b34316a4c6fc2d4a11da122/pkgs/development/haskell-modules/configuration-nix.nix#L1195-L1200

Unfortunately the override isn't applied to the versioned attribute due to overlay ordering.
