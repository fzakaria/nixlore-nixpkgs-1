From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.tailwind: fix build
Date: Sun, 09 Feb 2025 16:23:33 +0000
Message-ID: <380641.rc1948143217@nixpkgs.nixlore.dev>
In-Reply-To: <380641.rc1948122026@nixpkgs.nixlore.dev>
References: <380641@nixpkgs.nixlore.dev> <380641.rc1948122026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380641#discussion_r1948143217
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1426,6 +1426,16 @@ self: super: builtins.intersectAttrs super {
> [...]
> +        # Added a shim for the `tailwindcss` CLI entry point
> +        nativeBuildInputs = (oa.nativeBuildInputs or []) ++ [ pkgs.buildPackages.makeBinaryWrapper ];
> +        postInstall = (oa.postInstall or "") + ''
> +          nodePath=""
> +          for p in "$out" "${pkgs.nodePackages.postcss}" $plugins; do
> +            nodePath="$nodePath''${nodePath:+:}$p/lib/node_modules"
> +          done
> +          makeWrapper "$out/bin/tailwind" "$out/bin/tailwindcss" --prefix NODE_PATH : "$nodePath"

# 🫣 🤦🏻‍♂️
Yes, I had this fixed in my test `.nix` file but failed to land it in the PR.
