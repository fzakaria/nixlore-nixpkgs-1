From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.amazonka: fix build
Date: Mon, 27 Jan 2025 14:21:44 +0000
Message-ID: <376564.rc1930609164@nixpkgs.nixlore.dev>
In-Reply-To: <376564.patch.a761d45ca2e1@nixpkgs.nixlore.dev>
References: <376564@nixpkgs.nixlore.dev> <376564.patch.a761d45ca2e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376564#discussion_r1930609164
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3114,3 +3114,33 @@ in
> [...]
> +    super.amazonka-core
> +    [
> +      (setAmazonkaSourceRoot "lib/amazonka-core")
> +      (addBuildDepends [ self.microlens self.microlens-contra self.microlens-pro ])
> +      (overrideCabal (drv: { editedCabalFile = null; revision = null; }))
> +    ];
> +  amazonka = assert super.amazonka.version == "2.0"; setAmazonkaSourceRoot "lib/amazonka" (doJailbreak super.amazonka);
> +} // amazonkaServiceOverrides)

Move this before the manual overrides, so we don't need to rely on the distinctness of the sets, but can statically know that e.g. the `amazonka-core` manual override will win. This would also allow you to drop the extra check in `isAmazonkaService`.
