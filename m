From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] argc: support cross-compilation
Date: Sun, 28 Apr 2024 09:37:15 +0000
Message-ID: <305729.rc1582071343@nixpkgs.nixlore.dev>
In-Reply-To: <305729.patch.c0eb246672df@nixpkgs.nixlore.dev>
References: <305729@nixpkgs.nixlore.dev> <305729.patch.c0eb246672df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305729#discussion_r1582071343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  cargoHash = "sha256-D1T9FWTvwKtAYoqFlR2OmLRLGWhPJ9D8J7lq/QKcBoM=";
> +
> +  nativeBuildInputs = [ installShellFiles ] ++ lib.optional (!canExecuteHost) argc;
> +
> +  postInstall = ''
> +    INSTALL_SHELL_FILE_PATH="${lib.optionalString canExecuteHost ''''${!outputBin}/bin''${PATH:+:}''}''${PATH-}"
> +
> +    PATH="$INSTALL_SHELL_FILE_PATH" installShellCompletion --cmd argc \

We don't need to indirect the bin output here, as the package only has one output.

Instead of doing complex shell logic here, we can just turn argc into a variable, put it in a let in and set it to $out/bin/argc if we are not doing cross and otherwise to the binary for the executing platform.
