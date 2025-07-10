From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cup-docker{,-noserver}: init at 3.4.0
Date: Thu, 10 Jul 2025 12:25:21 +0000
Message-ID: <412710.rc2197581667@nixpkgs.nixlore.dev>
In-Reply-To: <412710.rc2196286387@nixpkgs.nixlore.dev>
References: <412710@nixpkgs.nixlore.dev> <412710.rc2196286387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412710#discussion_r2197581667
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +      runHook postInstall
> +    '';
> +    outputHash = "sha256-Ac1PJYmTQv9XrmhmF1p77vdXh8252hz0CUKxJA+VQR4=";
> +    outputHashAlgo = "sha256";
> +    outputHashMode = "recursive";
> +  });
> +in
> +rustPlatform.buildRustPackage {

Mixed use of `rec`, `let-in` and `finalAttrs` derivations is not IMO a blocker. (`finalAttrs: rec { ... }` would be however.). I'll migrate it however to finalAttrs in my fixup. :+1:
