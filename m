From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.ms-vscode-cpptools: 1.20.5 -> 1.21.4
Date: Mon, 29 Jul 2024 15:48:08 +0000
Message-ID: <330165.rc1695465786@nixpkgs.nixlore.dev>
In-Reply-To: <330165.rc1693336701@nixpkgs.nixlore.dev>
References: <330165@nixpkgs.nixlore.dev> <330165.rc1693336701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330165#discussion_r1695465786
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
> @@ -73,35 +76,40 @@ vscode-utils.buildVscodeMarketplaceExtension {
> [...]
> +      find "${clang-tools}" -mindepth 1 -maxdepth 1 | xargs ln -s -t "./LLVM"
> +
> +      # Patching binaries
> +      chmod +x bin/cpptools bin/cpptools-srv bin/cpptools-wordexp debugAdapters/bin/OpenDebugAD7
> +      patchelf --replace-needed liblttng-ust.so.0 liblttng-ust.so.1 ./debugAdapters/bin/libcoreclrtraceptprovider.so
> +    ''
> +    + lib.optionalString isx86Linux ''
> +      chmod +x bin/cpptools

@kjeremy My bad it should have been `bin/libc.so`, should be fixed now.
