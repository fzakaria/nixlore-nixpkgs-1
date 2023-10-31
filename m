From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thud: 0.3.0 -> 0.3.1
Date: Tue, 31 Oct 2023 15:10:58 +0000
Message-ID: <264258.rc1377751825@nixpkgs.nixlore.dev>
In-Reply-To: <264258.patch.e9b4856537bf@nixpkgs.nixlore.dev>
References: <264258@nixpkgs.nixlore.dev> <264258.patch.e9b4856537bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264258#discussion_r1377751825
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thud/package.nix b/pkgs/by-name/th/thud/package.nix
> @@ -25,14 +26,16 @@ rustPlatform.buildRustPackage rec {
> [...]
> -      --fish <(cat completions/thud.fish) \
> -      --zsh <(cat completions/_thud)
> +      --bash <(cat target/completions/thud.bash) \
> +      --fish <(cat target/completions/thud.fish) \
> +      --zsh <(cat target/completions/_thud)
>    '';
> 
> +  passthru.updateScript = nix-update-script { };

Nitpick: Can you split this into another commit?

Order does not matter. E.g.
- `thud: add passthru.updateScript`
- `thud: 0.3.0 -> 0.3.1`
