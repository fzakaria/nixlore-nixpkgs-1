From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: split cuda and rocm from service test
Date: Sun, 14 Jul 2024 19:32:38 +0000
Message-ID: <326939.rc1677192853@nixpkgs.nixlore.dev>
In-Reply-To: <326939.patch.aa8e02582ddd@nixpkgs.nixlore.dev>
References: <326939@nixpkgs.nixlore.dev> <326939.patch.aa8e02582ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326939#discussion_r1677192853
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

question (optional): Would it be possible to use `runTest` instead ?
