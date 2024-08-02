From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] step-cli: install shell completion
Date: Fri, 02 Aug 2024 08:42:36 +0000
Message-ID: <331629.rc1701513131@nixpkgs.nixlore.dev>
In-Reply-To: <331629.patch.81343957e651@nixpkgs.nixlore.dev>
References: <331629@nixpkgs.nixlore.dev> <331629.patch.81343957e651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331629#discussion_r1701513131
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/step-cli/package.nix b/pkgs/by-name/st/step-cli/package.nix
> @@ -2,40 +2,51 @@
> [...]
> -      maintainers = with lib.maintainers; [isabelroses];
> -      platforms = lib.platforms.linux ++ lib.platforms.darwin;
> -      mainProgram = "step";
> -    };
> -  }
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

This will break cross compilation (e.g. `nix build .#pkgsCross.aarch64-multiplatform.step-cli -L`).
Could you add `lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)` to guard against that (and add `stdenv` to the derivation inputs)?
See also https://nixos.org/manual/nixpkgs/unstable/#installshellfiles .
