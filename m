From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-cli: remove Cargo.lock
Date: Wed, 12 Mar 2025 19:50:34 +0000
Message-ID: <389236.rc1992196172@nixpkgs.nixlore.dev>
In-Reply-To: <389236.patch.7ce7d5d22976@nixpkgs.nixlore.dev>
References: <389236@nixpkgs.nixlore.dev> <389236.patch.7ce7d5d22976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389236#discussion_r1992196172
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solana-cli/package.nix b/pkgs/by-name/so/solana-cli/package.nix
> @@ -102,6 +99,12 @@ rustPlatform.buildRustPackage rec {
>        Libsystem
>      ];
>  
> +  doInstallCheck = true;
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/solana";
> +  versionCheckProgramArg = "--version";

Is this new? I didn't know it was a thing :o
