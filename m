From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanche-cli: init at 1.9.2
Date: Sat, 28 Jun 2025 06:39:00 +0000
Message-ID: <420680.rc2173146949@nixpkgs.nixlore.dev>
In-Reply-To: <420680.patch.e4e1cc33fe66@nixpkgs.nixlore.dev>
References: <420680@nixpkgs.nixlore.dev> <420680.patch.e4e1cc33fe66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420680#discussion_r2173146949
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalanche-cli/package.nix b/pkgs/by-name/av/avalanche-cli/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    mv $out/bin/avalanche-cli $out/bin/avalanche
> +
> +    ${lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +      installShellCompletion --cmd avalanche \
> +        --bash <($out/bin/avalanche completion bash) \
> +        --fish <($out/bin/avalanche completion fish) \
> +        --zsh <($out/bin/avalanche completion zsh)
> +    ''}

Non-blocking suggestion: there's a more cross-friendly way to generate completions
```suggestion
    ${lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
      let
        emulator = stdenv.hostPlatform.emulator buildPackages;
      in
      ''
        installShellCompletion --cmd avalanche \
          --bash <(${emulator} $out/bin/avalanche completion bash) \
          --fish <(${emulator} $out/bin/avalanche completion fish) \
          --zsh <(${emulator} $out/bin/avalanche completion zsh)
      ''
    )}
```
Source: https://nixos.org/manual/nixpkgs/stable/#installshellfiles-installshellcompletion-exampleusage-guarded
