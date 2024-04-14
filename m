From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: CUDA fixes
Date: Sun, 14 Apr 2024 22:14:23 +0000
Message-ID: <304069.rc1564952327@nixpkgs.nixlore.dev>
In-Reply-To: <304069.rc1564827845@nixpkgs.nixlore.dev>
References: <304069@nixpkgs.nixlore.dev> <304069.rc1564827845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304069#discussion_r1564952327
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -151,6 +150,7 @@ effectiveStdenv.mkDerivation rec {
>    ]);
>  
>    nativeCheckInputs = lib.optionals pythonSupport (with python3Packages; [
> +    gtest

I'm all sleepy, but this is probably relevant and I plan to acquaint tomorrow: https://github.com/NixOS/nixpkgs/pull/206742/files#diff-9538c800780031db3dfa7746f5a36fbbc895c60fdc896385bedd36940927427dR51

TLDR: I guess this normalizes disabling tests during cross-compilation
