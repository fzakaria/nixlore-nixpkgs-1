From: "FraGag" <FraGag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.vadimcn.vscode-lldb: 1.10.0 -> 1.11.4
Date: Mon, 31 Mar 2025 03:41:58 +0000
Message-ID: <383013.rc2020378503@nixpkgs.nixlore.dev>
In-Reply-To: <383013.rc2019989826@nixpkgs.nixlore.dev>
References: <383013@nixpkgs.nixlore.dev> <383013.rc2019989826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383013#discussion_r2020378503
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -5103,7 +5107,17 @@ let
> [...]
> 
> -      vadimcn.vscode-lldb = callPackage ./vadimcn.vscode-lldb { llvmPackages = llvmPackages_14; };
> +      vadimcn.vscode-lldb = callPackage ./vadimcn.vscode-lldb {
> +        llvmPackages = llvmPackages_19;
> +        # The adapter is meant to be compiled with clang++,
> +        # based on the provided CMake toolchain files.
> +        # <https://github.com/vadimcn/codelldb/tree/master/cmake>
> +        rustPlatform = makeRustPlatform {

On one hand, doing this directly in `vscode-lldb` makes it harder to `override` (I guess this is why so many derivations use `override` in this way in `all-packages.nix`). On the other hand, with the introduction of `pkgs/by-name`, perhaps there's a shift away from that pattern (For example, in https://github.com/NixOS/nixpkgs/pull/387764, a bunch of package functions in `pkgs/by-name` changed their `sfml` argument to `sfml_2`. Previously, this would probably have been done with `override`s in `all-packages.nix` or whatever other `.nix` file includes the package).

I'll change it per your suggestion, I also agree that this bloat in `.../vscode/extensions/default.nix` is not pretty. :)
