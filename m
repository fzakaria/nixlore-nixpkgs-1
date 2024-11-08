From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cunicu: init at 0.5.53
Date: Fri, 08 Nov 2024 09:22:41 +0000
Message-ID: <354164.rc1833997429@nixpkgs.nixlore.dev>
In-Reply-To: <354164.patch.1b6ddea547bb@nixpkgs.nixlore.dev>
References: <354164@nixpkgs.nixlore.dev> <354164.patch.1b6ddea547bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354164#discussion_r1833997429
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cunicu/package.nix b/pkgs/by-name/cu/cunicu/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  postInstall = ''
> +    install -d $out/usr/share/man/man1
> +    install ./docs/usage/man/*.1 $out/usr/share/man/man1
> +    install -D <(cunicu completion bash) $out/share/bash-completion/completions/cunicu
> +    install -D <(cunicu completion fish) $out/share/fish/vendor_completions.d/cunicu.fish
> +    install -D <(cunicu completion zsh) $out/share/zsh/vendor-completions/_cunicu
> +  '';

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    cunicu docs --with-frontmatter
    installManpage ./docs/usage/man/*.1
    installShellCompletion \
      --bash <(cunicu completion bash) \
      --zsh <(cunicu completion zsh) \
      --fish <(cunicu completion fish)
  '';
```
https://nixos.org/manual/nixpkgs/unstable/#installshellfiles
