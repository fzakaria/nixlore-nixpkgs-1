From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: split cuda and rocm from service test
Date: Sun, 14 Jul 2024 20:33:42 +0000
Message-ID: <326939.rc1677200963@nixpkgs.nixlore.dev>
In-Reply-To: <326939.rc1677192853@nixpkgs.nixlore.dev>
References: <326939@nixpkgs.nixlore.dev> <326939.rc1677192853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326939#discussion_r1677200963
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -686,6 +686,8 @@ in {
>    oddjobd = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./oddjobd.nix {};
>    oh-my-zsh = handleTest ./oh-my-zsh.nix {};
>    ollama = handleTest ./ollama.nix {};
> +  ollama-cuda = handleTestOn ["x86_64-linux" "aarch64-linux"] ./ollama-cuda.nix {};
> +  ollama-rocm = handleTestOn ["x86_64-linux" "aarch64-linux"] ./ollama-rocm.nix {};

What's the difference between `handleTest` and `runTest`? Does `runTest` use a vm too? Is `runTest` effective for testing nixos modules? Is there any documentation you could point me to (I couldn't find any)?
