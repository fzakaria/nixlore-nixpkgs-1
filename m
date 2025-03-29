From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.vadimcn.vscode-lldb: 1.10.0 -> 1.11.4
Date: Sat, 29 Mar 2025 22:08:02 +0000
Message-ID: <383013.rc2019989826@nixpkgs.nixlore.dev>
In-Reply-To: <383013.patch.547cbe705fb1@nixpkgs.nixlore.dev>
References: <383013@nixpkgs.nixlore.dev> <383013.patch.547cbe705fb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383013#discussion_r2019989826
X-GitHub-Login: r4v3n6101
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

I guess it would be nice to define it in `vscode-lldb` itself, to prevent `vscode`'s file bloating
