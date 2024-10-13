From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.blink-cmp: init at 0.3.1
Date: Sun, 13 Oct 2024 12:21:16 +0000
Message-ID: <348105.rc1798298490@nixpkgs.nixlore.dev>
In-Reply-To: <348105.patch.79bb6a739116@nixpkgs.nixlore.dev>
References: <348105@nixpkgs.nixlore.dev> <348105.patch.79bb6a739116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348105#discussion_r1798298490
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -199,6 +199,51 @@ in
> [...]
> +        rev = "deba523406f45eb0a227c33d57a8d75a79abb4cf";
> +        hash = "sha256-0lsyk03bjz4564j9k10vkwcc301vlz8xib86hfc527lbhba2jham";
> +      };
> +      blink-fuzzy-lib = rustPlatform.buildRustPackage {
> +        pname = "blink-fuzzy-lib";
> +        inherit version src;
> +
> +        sourceRoot = "./.";

You can test whether the package builds by running `nix-build -A vimPlugins.blink-cmp` in the root of your local nixpkgs fork.

Currently it fails with `error: getting status of 'error: getting status of [...]/nixpkgs/pkgs/applications/editors/vim/plugins/Cargo.lock': No such file or directory
`. The reason for this error is In the upstream flake, there's a Cargo.lock file next to the flake.nix, but it's not the case in nixpkgs.

Copying the upstream flake is a good starting point, but you need to modify a few things to make it work in nixpkgs. Consider looking at another nvim plugin that has a rust dependency like [nvim-spectre](https://github.com/nixos/nixpkgs/blob/ad770642546822d5146f23f739c4bd57d850f13e/pkgs/applications/editors/vim/plugins/overrides.nix#L1629-L1656).
