From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-cli: init at 0.0.29
Date: Fri, 31 Jan 2025 19:36:10 +0000
Message-ID: <375965.rc1937849063@nixpkgs.nixlore.dev>
In-Reply-To: <375965.rc1937429814@nixpkgs.nixlore.dev>
References: <375965@nixpkgs.nixlore.dev> <375965.rc1937429814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375965#discussion_r1937849063
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-cli/package.nix b/pkgs/by-name/fi/filen-cli/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  env.FILEN_CLI_CRYPTO_BASE_KEY = "f47fb2011c90d8aad21f7415d19989cea2c1ac8bc674daf36af48de8697a83e0";
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/filen";
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  # Writes $HOME/Library/Application Support on darwin
> +  doInstallCheck = !stdenv.hostPlatform.isDarwin;

I think that won't work, `versionCheckHook` runs the binary using `env --ignore-environment`; `PATH` and `HOME` won't be present there.
