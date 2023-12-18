From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rescrobbled: init at 0.7.1
Date: Mon, 18 Dec 2023 15:35:23 +0000
Message-ID: <274553.rc1430316077@nixpkgs.nixlore.dev>
In-Reply-To: <274553.patch.01bc4d1e857f@nixpkgs.nixlore.dev>
References: <274553@nixpkgs.nixlore.dev> <274553.patch.01bc4d1e857f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274553#discussion_r1430316077
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rescrobbled/package.nix b/pkgs/by-name/re/rescrobbled/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "InputUsername";
> +    repo = "rescrobbled";
> +    rev = "v${version}";
> +    hash = "sha256-1E+SeKjHCah+IFn2QLAyyv7jgEcZ1gtkh8iHgiVBuz4=";
> +  };
> +
> +  cargoLock.lockFile = src + "/Cargo.lock";

The evaluation fails because `buildRustPackage` tries to read `lockFile` but since it is inside a derivation, it requires [import from derivation](https://nixos.org/manual/nix/stable/language/import-from-derivation.html), which is not allowed in Nixpkgs.
