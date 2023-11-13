From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: Suppress spammy warnings
Date: Mon, 13 Nov 2023 23:53:27 +0000
Message-ID: <266995.rc1391823897@nixpkgs.nixlore.dev>
In-Reply-To: <266995.rc1391806941@nixpkgs.nixlore.dev>
References: <266995@nixpkgs.nixlore.dev> <266995.rc1391806941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266995#discussion_r1391823897
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -290,6 +290,22 @@ in buildPythonPackage rec {
> [...]
> +    "-Wno-deprecated-declarations"
> +    "-Wno-defaulted-function-deleted"
> +    "-Wno-pass-failed"
> +  ] ++ [
> +    "-Wno-unused-command-line-argument"
> +    "-Wno-maybe-uninitialized"
> +    "-Wno-uninitialized"
> +    "-Wno-array-bounds"

This in postPatch
`find . -type f -iname "*.cmake" -o -iname "CMakeLists.txt" -o -iname "Makefile" -exec sed -i '/-Wall/d' {} \;`

will get rid of the `Wall`'s but many of these projects enable individual `-W` too so it's not very useful
