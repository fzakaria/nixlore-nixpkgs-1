From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usque: init at 1.4.1
Date: Sun, 06 Jul 2025 07:36:23 +0000
Message-ID: <399064.rc2188083099@nixpkgs.nixlore.dev>
In-Reply-To: <399064.patch.80b321b88f9a@nixpkgs.nixlore.dev>
References: <399064@nixpkgs.nixlore.dev> <399064.patch.80b321b88f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399064#discussion_r2188083099
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usque/package.nix b/pkgs/by-name/us/usque/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    in
> +    ''
> +      installShellCompletion --cmd usque \
> +        --bash <(${emulator} $out/bin/usque completion bash) \
> +        --fish <(${emulator} $out/bin/usque completion fish) \
> +        --zsh <(${emulator} $out/bin/usque completion zsh)
> +    ''
> +  );

```suggestion
  nativeBuildInputs = [ installShellFiles ];

  postInstall =
    let
      exe =
        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
          "$out/bin/usque"
        else
          lib.getExe buildPackages.usque;
    in
    ''
      installShellCompletion --cmd usque \
        --bash <(${exe} completion bash) \
        --fish <(${exe} completion fish) \
        --zsh <(${exe} completion zsh)
    '';

```
using emulator to install shell completions and/or manpages is not advised any more, https://github.com/NixOS/nixpkgs/issues/308283#issuecomment-2443991607
To test this build `nix build -f . pkgsCross.aarch64-multiplatform.usque` and see the generated completions.

edit: Also you can mark old conversations as resolved once they are resolved.
