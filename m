From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.16.3 -> 1.18.0
Date: Wed, 12 Jun 2024 00:28:31 +0000
Message-ID: <319137.rc1635632314@nixpkgs.nixlore.dev>
In-Reply-To: <319137.rc1635514638@nixpkgs.nixlore.dev>
References: <319137@nixpkgs.nixlore.dev> <319137.rc1635514638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319137#discussion_r1635632314
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -59,30 +62,36 @@ let
> [...]
>    onnx = fetchFromGitHub {
>      owner = "onnx";
>      repo = "onnx";
> -    rev = "refs/tags/v1.14.1";
> -    hash = "sha256-ZVSdk6LeAiZpQrrzLxphMbc1b3rNUMpcxcXPP8s/5tE=";
> +    rev = "refs/tags/v1.16.1";
> +    hash = "sha256-I1wwfn91hdH3jORIKny0Xc73qW2P04MjkVCgcaNnQUE=";
>    };

so i can open a PR updating `onnx` to 1.16.1 & then reference the source here; is there a preference for how to structure that?

i guess `python3Packages` is already an argument, so it could just be `python3Packages.onnx_1_16.src` & some comment or assertion indicating that we want compatibility checks in a similar fashion to how other packages with source dependencies like this are structured?
