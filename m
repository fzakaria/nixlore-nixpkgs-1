From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages_{10*,11*}: warn about upcoming removal
Date: Sun, 15 Sep 2024 21:58:54 +0000
Message-ID: <342112.rc1760353786@nixpkgs.nixlore.dev>
In-Reply-To: <342112.rc1760263389@nixpkgs.nixlore.dev>
References: <342112@nixpkgs.nixlore.dev> <342112.rc1760263389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342112#discussion_r1760353786
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -123,4 +123,6 @@ let
>      fixedPoints.extends composedExtension passthruFunction
>    );
>  in
> -cudaPackages
> +lib.warnIf (lib.versionOlder cudaVersion "12.0" && config.allowAliases)

In either case, thanks for picking this
