From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asdf-vm: Update asdf-vm to version 0.18.0
Date: Wed, 09 Jul 2025 18:49:38 +0000
Message-ID: <423851.rc2195752467@nixpkgs.nixlore.dev>
In-Reply-To: <423851.patch.7aab529be764@nixpkgs.nixlore.dev>
References: <423851@nixpkgs.nixlore.dev> <423851.patch.7aab529be764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423851#discussion_r2195752467
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asdf-vm/package.nix b/pkgs/by-name/as/asdf-vm/package.nix
> @@ -1,89 +1,58 @@
> [...]
> +        $out/bin/asdf completion zsh > $out/share/completions/_asdf || true
> +        $out/bin/asdf completion fish > $out/share/completions/asdf.fish || true
> +
> +        # Install completions to standard locations
> +        installShellCompletion --cmd asdf \
> +          --bash $out/share/completions/asdf.bash \
> +          --zsh $out/share/completions/_asdf \
> +          --fish $out/share/completions/asdf.fish

Could've make it a single step:
```suggestion
'' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
        installShellCompletion --cmd asdf \
          --bash <($out/bin/asdf completion bash) \
          --fish <($out/bin/asdf completion fish) \
          --zsh <($out/bin/asdf completion zsh)
```
The generation is executed only for native compilation, see https://nixos.org/manual/nixpkgs/stable/#installshellfiles-installshellcompletion-exampleusage-guarded for reference
