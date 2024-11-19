From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat: add completions to spacectl
Date: Tue, 19 Nov 2024 17:11:41 +0000
Message-ID: <357298.rc1848748096@nixpkgs.nixlore.dev>
In-Reply-To: <357298.patch.7a1656b23006@nixpkgs.nixlore.dev>
References: <357298@nixpkgs.nixlore.dev> <357298.patch.7a1656b23006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357298#discussion_r1848748096
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacectl/package.nix b/pkgs/by-name/sp/spacectl/package.nix
> @@ -17,6 +19,15 @@ buildGoModule rec {
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd spacectl \
> +      --bash <($out/bin/spacectl completion bash) \
> +      --fish <($out/bin/spacectl completion fish) \
> +      --zsh <($out/bin/spacectl completion zsh) \
> +  '';

More cross-compilation friendly:
```suggestion
  postInstall = let emulator = stdenv.hostPlatform.emulator buildPackages; in ''
    installShellCompletion --cmd spacectl \
      --bash <(${emulator} $out/bin/spacectl completion bash) \
      --fish <(${emulator} $out/bin/spacectl completion fish) \
      --zsh <(${emulator} $out/bin/spacectl completion zsh) \
  '';
```
