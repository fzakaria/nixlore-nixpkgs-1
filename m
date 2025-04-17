From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-cli: use finalAttrs pattern
Date: Thu, 17 Apr 2025 20:23:11 +0000
Message-ID: <399553.rc2049595987@nixpkgs.nixlore.dev>
In-Reply-To: <399553.patch.ec76c85c1130@nixpkgs.nixlore.dev>
References: <399553@nixpkgs.nixlore.dev> <399553.patch.ec76c85c1130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399553#discussion_r2049595987
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-cli/package.nix b/pkgs/by-name/en/ente-cli/package.nix
> @@ -50,27 +45,30 @@ buildGoModule {
> [...]
>      # > error setting password in keyring: exit status 195
>      #
> -    + lib.optionalString (stdenv.buildPlatform.isLinux && canExecute) ''
> -      export ENTE_CLI_CONFIG_PATH=$TMP
> -      export ENTE_CLI_SECRETS_PATH=$TMP/secrets
> +    +
> +      lib.optionalString
> +        (stdenv.buildPlatform.isLinux && stdenv.buildPlatform.canExecute stdenv.hostPlatform)

instead you could use an emulator to allow for completions to be generated when cross compiling
```nix
        (stdenv.buildPlatform.isLinux && stdenv.buildPlatform.canExecute stdenv.hostPlatform) (
          let
            emulator = stdenv.hostPlatform.emulator buildPackages;
          in
          ''
            export ENTE_CLI_CONFIG_PATH=$TMP
            export ENTE_CLI_SECRETS_PATH=$TMP/secrets
            installShellCompletion --cmd ente \
              --bash <(${emulator} $out/bin/ente completion bash) \
              --fish <(${emulator} $out/bin/ente completion fish) \
              --zsh <(${emulator} $out/bin/ente completion zsh)
          ''
        );
```
