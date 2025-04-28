From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ms-vscode.cpptools: aarch64-darwin support
Date: Mon, 28 Apr 2025 08:32:58 +0000
Message-ID: <401529.rc2063177865@nixpkgs.nixlore.dev>
In-Reply-To: <401529.patch.f57c4983bd7b@nixpkgs.nixlore.dev>
References: <401529@nixpkgs.nixlore.dev> <401529.patch.f57c4983bd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401529#discussion_r2063177865
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
> @@ -97,10 +101,15 @@ vscode-utils.buildVscodeMarketplaceExtension {
> [...]
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isLinux ''
>        patchelf --replace-needed liblttng-ust.so.0 liblttng-ust.so.1 ./debugAdapters/bin/libcoreclrtraceptprovider.so
>      ''
>      + lib.optionalString isx86Linux ''
>        chmod +x bin/libc.so
> +    ''
> +    + lib.optionalString isDarwin ''

```suggestion
    + lib.optionalString stdenv.hostPlatform.isDarwin ''
```

The `isDarwin` variable only used once and can be removed.
