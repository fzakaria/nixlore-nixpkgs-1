From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] `devShellTools`: add environment functions
Date: Thu, 18 Jul 2024 23:59:45 +0000
Message-ID: <324789.rc1683615884@nixpkgs.nixlore.dev>
In-Reply-To: <324789.patch.b5389e2ae9ce@nixpkgs.nixlore.dev>
References: <324789@nixpkgs.nixlore.dev> <324789.patch.b5389e2ae9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324789#discussion_r1683615884
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -261,6 +261,7 @@ in {
>    docker-rootless = handleTestOn ["aarch64-linux" "x86_64-linux"] ./docker-rootless.nix {};
>    docker-registry = handleTest ./docker-registry.nix {};
>    docker-tools = handleTestOn ["x86_64-linux"] ./docker-tools.nix {};
> +  docker-tools-nix-shell = runTestOn ["x86_64-linux"] ./docker-tools-nix-shell.nix;

Is there any reason for limiting this to x86_64-linux specifically?
FWIW this test passes on `aarch64-linux`.

```suggestion
  docker-tools-nix-shell = runTest ./docker-tools-nix-shell.nix;
```
