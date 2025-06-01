From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyrefly: init at 0.17.1
Date: Sun, 01 Jun 2025 09:32:17 +0000
Message-ID: <412863.rc2118941007@nixpkgs.nixlore.dev>
In-Reply-To: <412863.patch.b92f1fdc226d@nixpkgs.nixlore.dev>
References: <412863@nixpkgs.nixlore.dev> <412863.patch.b92f1fdc226d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412863#discussion_r2118941007
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  # requires unstable rust features
> +  RUSTC_BOOTSTRAP = 1;
> +
> +  nativeBuildInputs = [ rustPlatform.cargoSetupHook ];
> +
> +  meta = with lib; {

New uses of `with lib;` are discouraged as they introduce unclear variable references and scoping rules. Prefix each item under lib explicitly instead
