From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cargo-tauri: 1.7.1-unstable-2024-08-16 -> 2.1.0
Date: Sat, 05 Oct 2024 01:51:38 +0000
Message-ID: <346277.rc1788461518@nixpkgs.nixlore.dev>
In-Reply-To: <346277.rc1788375597@nixpkgs.nixlore.dev>
References: <346277@nixpkgs.nixlore.dev> <346277.rc1788375597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346277#discussion_r1788461518
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
> @@ -4,39 +4,41 @@
> [...]
>  
> -  # Manually specify the sourceRoot since this crate depends on other crates in the workspace. Relevant info at
> -  # https://discourse.nixos.org/t/difficulty-using-buildrustpackage-with-a-src-containing-multiple-cargo-workspaces/10202
> -  sourceRoot = "${src.name}/tooling/cli";
> -
> -  cargoHash = "sha256-VXg/dAhwPTSrLwJm8HNzAi/sVF9RqgpHIF3PZe1LjSA=";
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

This is IFD, which is [not allowed in nixpkgs](https://github.com/NixOS/nixpkgs/tree/92248b23e5925b7a69108488e1f6d4577eea9f76/pkgs#import-from-derivation)
