From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: split cuda and rocm from service test
Date: Sun, 14 Jul 2024 20:43:13 +0000
Message-ID: <326939.rc1677202296@nixpkgs.nixlore.dev>
In-Reply-To: <326939.rc1677192853@nixpkgs.nixlore.dev>
References: <326939@nixpkgs.nixlore.dev> <326939.rc1677192853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326939#discussion_r1677202296
X-GitHub-Login: drupol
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

`handleTest` and `runTest` are using the same technologies for testing. The only difference between the two is that writing tests using `runTest` seems to be simpler to write, a simple lambda function and it's done (there are examples in `nixos/tests/all-tests.nix`, check them out), while `handleTest` is a bit more complex with a call to `import ./make-test-python.nix`.
