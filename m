From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: add shell completions
Date: Mon, 14 Jul 2025 12:21:39 +0000
Message-ID: <424987.rc2204763281@nixpkgs.nixlore.dev>
In-Reply-To: <424987.patch.687e2d9ac086@nixpkgs.nixlore.dev>
References: <424987@nixpkgs.nixlore.dev> <424987.patch.687e2d9ac086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424987#discussion_r2204763281
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -71,7 +73,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      nativeBuildInputs = [
>        bun
>        writableTmpDirAsHomeHook
> -    ];
> +    ] ++ lib.optional installShellCompletions installShellFiles;

Sry, my mistake these are the wrong `nativeBuildInputs`. You need to add this to line [116](https://github.com/MXfive/nixpkgs/blob/687e2d9ac086aff25788137f0cdece094467a86d/pkgs/by-name/op/opencode/package.nix#L116).

```suggestion
    ];
```

please add

```nix
] ++ lib.optionals installShellCompletions [ installShellFiles ];
```
