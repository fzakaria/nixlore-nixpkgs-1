From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: Install shell completion
Date: Tue, 25 Mar 2025 16:00:12 +0000
Message-ID: <393103.rc2012436843@nixpkgs.nixlore.dev>
In-Reply-To: <393103.patch.50c374afc65d@nixpkgs.nixlore.dev>
References: <393103@nixpkgs.nixlore.dev> <393103.patch.50c374afc65d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393103#discussion_r2012436843
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcap-cli/package.nix b/pkgs/by-name/mc/mcap-cli/package.nix
> @@ -39,6 +44,13 @@ buildGoModule {
> [...]
>    ];
> 
> +  postInstall = ''
> +    installShellCompletion --cmd mcap \
> +      --bash <($out/bin/mcap completion bash) \
> +      --fish <($out/bin/mcap completion fish) \
> +      --zsh <($out/bin/mcap completion zsh)
> +  '';

This doesn't work when cross compiling (e.g. building `pkgsCross.aarch64-multiplatform.mcap-cli` on `x86_64-linux`). In this case, you could either disable the generation of shell completions or use an emulator (if available):
```suggestion
  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
    let
      emulator = stdenv.hostPlatform.emulator buildPackages;
    in
    ''
      installShellCompletion --cmd mcap \
        --bash <(${emulator} $out/bin/mcap completion bash) \
        --fish <(${emulator} $out/bin/mcap completion fish) \
        --zsh <(${emulator} $out/bin/mcap completion zsh)
    ''
  );
```
