From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcat-unwrapped: add shell completions
Date: Sun, 08 Jun 2025 14:06:48 +0000
Message-ID: <415029.rc2134712999@nixpkgs.nixlore.dev>
In-Reply-To: <415029.patch.71f3ac41e777@nixpkgs.nixlore.dev>
References: <415029@nixpkgs.nixlore.dev> <415029.patch.71f3ac41e777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415029#discussion_r2134712999
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcat-unwrapped/package.nix b/pkgs/by-name/mc/mcat-unwrapped/package.nix
> @@ -2,20 +2,33 @@
> [...]
> +  ];
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd mcat \
> +      --bash <($out/bin/mcat --generate bash) \
> +      --fish <($out/bin/mcat --generate fish) \
> +      --zsh <($out/bin/mcat --generate zsh)
> +  '';

```suggestion
  postInstall =
    let
      mcat =
        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
          placeholder "out"
        else
          buildPackages.mcat;
    in
    ''
      installShellCompletion --cmd mcat \
        --bash <(${mcat}/bin/mcat --generate bash) \
        --fish <(${mcat}/bin/mcat --generate fish) \
        --zsh <(${mcat}/bin/mcat --generate zsh)
    '';
```
