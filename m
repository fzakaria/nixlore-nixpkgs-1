From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: 2.1.2 -> 3.0.9
Date: Thu, 19 Jun 2025 23:36:48 +0000
Message-ID: <415707.rc2157781989@nixpkgs.nixlore.dev>
In-Reply-To: <415707.rc2147410426@nixpkgs.nixlore.dev>
References: <415707@nixpkgs.nixlore.dev> <415707.rc2147410426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415707#discussion_r2157781989
X-GitHub-Login: pinage404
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

Since the last version, creating config is not required anymore

I have re-inlined home creation
