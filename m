From: "plebhash" <plebhash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Mon, 01 Jul 2024 16:32:10 +0000
Message-ID: <323696.rc1661296765@nixpkgs.nixlore.dev>
In-Reply-To: <323696.rc1660604445@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev> <323696.rc1660604445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#discussion_r1661296765
X-GitHub-Login: plebhash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liana/default.nix b/pkgs/by-name/li/liana/default.nix
> @@ -61,27 +63,29 @@ rustPlatform.buildRustPackage rec {
>      systemd
>    ];
>  
> -  sourceRoot = "${src.name}/gui";
> +  sourceRoot = if withGui then "${src.name}/gui" else null;

according to the [docs on `rustPlatform`](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#compiling-non-rust-packages-that-include-rust-code-compiling-non-rust-packages-that-include-rust-code):

> sourceRoot: when the `Cargo.lock`/`Cargo.toml` are in a subdirectory, `sourceRoot` specifies the relative path to these files.

so the rationale here was: if `withGui` is `false`, then we avoid defining `sourceRoot`

if I change this line to:
```
  sourceRoot = if withGui then "${src.name}/gui" else "${src.name}";
```

compilation also works, so I think either way should be fine.
