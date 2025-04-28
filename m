From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ms-vscode.cpptools: aarch64-darwin support
Date: Mon, 28 Apr 2025 08:31:18 +0000
Message-ID: <401529.rc2063174753@nixpkgs.nixlore.dev>
In-Reply-To: <401529.patch.f57c4983bd7b@nixpkgs.nixlore.dev>
References: <401529@nixpkgs.nixlore.dev> <401529.patch.f57c4983bd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401529#discussion_r2063174753
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
> @@ -68,13 +73,12 @@ vscode-utils.buildVscodeMarketplaceExtension {
> [...]
>    buildInputs = [
>      jq
> -    lttng-ust
>      libkrb5
>      zlib
>      (lib.getLib stdenv.cc.cc)
> -  ];
> +  ] ++ (if stdenv.hostPlatform.isLinux then [ lttng-ust ] else [ ]);

```suggestion
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [
    lttng-ust
  ];
```
