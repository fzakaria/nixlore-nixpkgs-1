From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: 2.1.2 -> 3.0.9
Date: Sun, 15 Jun 2025 03:14:28 +0000
Message-ID: <415707.rc2147410426@nixpkgs.nixlore.dev>
In-Reply-To: <415707.patch.0e243d51d12d@nixpkgs.nixlore.dev>
References: <415707@nixpkgs.nixlore.dev> <415707.patch.0e243d51d12d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415707#discussion_r2147410426
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gk-cli/package.nix b/pkgs/by-name/gk/gk-cli/package.nix
> @@ -28,18 +29,49 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +          timeout 3 `# Use timeout because gk hangs instead of closing in the sandbox` \
> +          $out/bin/gk completion "$TARGET_SHELL"
> +        )
> +    }
> +
> +    generate_completion bash
> +    generate_completion fish
> +    generate_completion zsh

the `generate_completion` becomes a bit complex to read when it controls everything, but a simple `mkhome` is quicker to grasp. How about
```suggestion
    # We use timeout because gk hangs instead of closing in the sandbox
    # We use 3 different homes since the timeouts make gk/dgraph/badger create corrupt caches
    mkhome() {
      TMP_HOME=$(mktemp --directory)
      # Create empty config file to avoid "no config file found" errors
      mkdir --parents "$TMP_HOME/.gk/cli/"
      touch "$TMP_HOME/.gk/cli/gk_config.yaml"
      echo "$TMP_HOME"
    }
    installShellCompletion --cmd gk \
      --bash <(HOME="$(mkhome)" timeout 3 $out/bin/gk completion bash) \
      --fish <(HOME="$(mkhome)" timeout 3 $out/bin/gk completion fish) \
      --zsh <(HOME="$(mkhome)" timeout 3 $out/bin/gk completion zsh)

```
