From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mousecape: init at 1813
Date: Tue, 26 Mar 2024 10:10:52 +0000
Message-ID: <299032.rc1538937241@nixpkgs.nixlore.dev>
In-Reply-To: <299032.rc1538793280@nixpkgs.nixlore.dev>
References: <299032@nixpkgs.nixlore.dev> <299032.rc1538793280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299032#discussion_r1538937241
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/mousecape/default.nix b/pkgs/os-specific/darwin/mousecape/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +    mkdir -p $out/Applications
> +    mv Mousecape.app $out/Applications
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Hello there,

Maintainers are here to help, so thank you for your kind words, much appreciated.

Replying to your questions now:

1. No, your assertion is not true. Counter example: https://github.com/DontEatOreo/nixpkgs/blob/91f212d4699be23336ec13f738227b6dbfa6f802/pkgs/os-specific/darwin/apparency/default.nix#L35
  ```
  ❯ rg mainProgram ./pkgs/os-specific/darwin | wc -l
  15
  ```
2. It's a good practice. Technically, using `with lib;` is fine. There are [initiative](https://github.com/NixOS/nixpkgs/issues/208242) cleaning toplevel `with lib;`, but I somehow enforce it when it is applied to sets when doing reviews.
