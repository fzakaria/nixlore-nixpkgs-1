From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: 2.1.2 -> 3.0.9
Date: Sun, 15 Jun 2025 13:50:50 +0000
Message-ID: <415707.rc2148042611@nixpkgs.nixlore.dev>
In-Reply-To: <415707.rc2147410426@nixpkgs.nixlore.dev>
References: <415707@nixpkgs.nixlore.dev> <415707.rc2147410426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415707#discussion_r2148042611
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

Good idea to separate the home creation

---

I would like to have one source of truth for the config file instead of repeating a part of the path

I separated the config creation like the home creation

---

To generate completion, we have 3 workaround :
* Change `HOME`
* Create an empty config file
* The `timeout` to fasten the build

I would prefer to extract them to be more explicit
