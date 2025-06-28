From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serenityos-emoji-font: init at 0-unstable-2025-05-31
Date: Sat, 28 Jun 2025 09:55:00 +0000
Message-ID: <407778.rc2173190830@nixpkgs.nixlore.dev>
In-Reply-To: <407778.patch.cc5baeb412d9@nixpkgs.nixlore.dev>
References: <407778@nixpkgs.nixlore.dev> <407778.patch.cc5baeb412d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407778#discussion_r2173190830
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serenityos-emoji-font/package.nix b/pkgs/by-name/se/serenityos-emoji-font/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +        (fetchpatch2 {
> +          url = urlFor "0002-pixart2svg-no-style";
> +          hash = "sha256-4Puh00Tuuf7oxxqQQ1yRd9Hy51ZkgnjMJ23aoHuMdE8=";
> +        })
> +        (fetchpatch2 {
> +          url = urlFor "0003-pixart2svg-imageio-deprecation-warning";
> +          hash = "sha256-Exm9klFG2cteElHJOoYTLYVOGliR+btqC0q6Xq+q33A=";
> +        })

You have removed `extraPrefix` from patches but didn't update the hashes. For fixed output derivations hash is the only thing that matters so you need to regenerate it after making changes, otherwise you get the cached version from your nix store.

The upstream patches are not in unified diff format so you'll need some `extraPrefix` for them to work. You can use `"./"` and remove the `sourceRoot = ".";` to make them work.
