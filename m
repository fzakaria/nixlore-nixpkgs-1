From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] await: 1.0.1 -> 1.0.2
Date: Fri, 02 Aug 2024 20:41:24 +0000
Message-ID: <331751.rc1702301262@nixpkgs.nixlore.dev>
In-Reply-To: <331751.patch.6f0a079ba56b@nixpkgs.nixlore.dev>
References: <331751@nixpkgs.nixlore.dev> <331751.patch.6f0a079ba56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331751#discussion_r1702301262
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/await/package.nix b/pkgs/by-name/aw/await/package.nix
> @@ -27,6 +30,10 @@ stdenv.mkDerivation rec {
>      install -Dm755 await -t $out/bin
>      install -Dm444 LICENSE -t $out/share/licenses/await
>      install -Dm444 README.md -t $out/share/doc/await
> +    installShellCompletion --cmd await \
> +      --bash <($out/bin/await --autocomplete-bash) \
> +      --fish <($out/bin/await --autocomplete-fish) \
> +      --zsh <($out/bin/await --autocomplete-zsh)

```suggestion
    installShellCompletion --cmd await autocomplete.{bash,fish,zsh}
```

Using the pregenerated files is still preferred, just need to set the cmd flag.
