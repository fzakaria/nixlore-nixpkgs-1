From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: embed path to `emcc` so that `build --wasm` works
Date: Thu, 04 Apr 2024 03:52:15 +0000
Message-ID: <301336.rc1550847240@nixpkgs.nixlore.dev>
In-Reply-To: <301336.patch.4852095139df@nixpkgs.nixlore.dev>
References: <301336@nixpkgs.nixlore.dev> <301336.patch.4852095139df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301336#discussion_r1550847240
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -114,6 +116,19 @@ rustPlatform.buildRustPackage {
> [...]
>      ++ lib.optionals webUISupport [ emscripten ];
>  
> +  patches = lib.optionals webUISupport [
> +    (fetchpatch2 {
> +      name = "stdlib-symbol-fix.patch";
> +      url = "https://github.com/tree-sitter/tree-sitter/commit/8ab14a0ee5128a49648e0904b122ecb7e6aa2d3f.patch";
> +      hash = "sha256-VE3cB0+MNgj2he4aSUEkxMZO1ZQ3Fzq5uM3emBPE3no=";
> +    })

I believe this commit is included in tree-sitter≥0.21.0. 
`staging` has tree-sitter 0.22.2, so it's going to conflict in the next `staging-next` merge
