From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groestlcoin: 25.0 -> 26.0
Date: Fri, 15 Dec 2023 16:50:22 +0000
Message-ID: <273976.rc1428200796@nixpkgs.nixlore.dev>
In-Reply-To: <273976.patch.4df2ae80a33c@nixpkgs.nixlore.dev>
References: <273976@nixpkgs.nixlore.dev> <273976.patch.4df2ae80a33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273976#discussion_r1428200796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/groestlcoin/default.nix b/pkgs/applications/blockchains/groestlcoin/default.nix
> @@ -51,12 +52,28 @@ stdenv.mkDerivation rec {
> [...]
> +    installShellCompletion --bash contrib/completions/bash/groestlcoind.bash
> +    installShellCompletion --bash contrib/completions/bash/groestlcoin-tx.bash
> +
> +    installShellCompletion --fish contrib/completions/fish/groestlcoin-cli.fish
> +    installShellCompletion --fish contrib/completions/fish/groestlcoind.fish
> +    installShellCompletion --fish contrib/completions/fish/groestlcoin-tx.fish
> +    installShellCompletion --fish contrib/completions/fish/groestlcoin-util.fish
> +    installShellCompletion --fish contrib/completions/fish/groestlcoin-wallet.fish

```suggestion
    for file in contrib/completions/fish/groestlcoin-*.fish; do
      installShellCompletion --fish $file
    done
```
we can shorten this a bit
