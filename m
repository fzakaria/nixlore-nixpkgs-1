From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: embed path to `emcc` so that `build --wasm` works
Date: Thu, 04 Apr 2024 04:02:00 +0000
Message-ID: <301336.rc1550851759@nixpkgs.nixlore.dev>
In-Reply-To: <301336.rc1550847240@nixpkgs.nixlore.dev>
References: <301336@nixpkgs.nixlore.dev> <301336.rc1550847240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301336#discussion_r1550851759
X-GitHub-Login: philiptaron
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

Hot. Yeah it will conflict. What was the CR that landed it? I'll try to retarget if there's work to do, or close if it Just Works.
