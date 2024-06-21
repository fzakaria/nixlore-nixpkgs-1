From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure-lsp: 2023.08.06-00.28.06 -> 2024.04.22-11.50.26
Date: Fri, 21 Jun 2024 07:37:49 +0000
Message-ID: <310027.rc1648545109@nixpkgs.nixlore.dev>
In-Reply-To: <310027.rc1631781355@nixpkgs.nixlore.dev>
References: <310027@nixpkgs.nixlore.dev> <310027.rc1631781355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310027#discussion_r1648545109
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/clojure-lsp/default.nix b/pkgs/development/tools/misc/clojure-lsp/default.nix
> @@ -12,26 +12,27 @@
> [...]
>    extraNativeImageBuildArgs = [
>      "--no-fallback"
>      "--native-image-info"
> +    "--features=clj_easy.graal_build_time.InitClojureClasses"
>    ];
>  
> -  doCheck = true;
> +  doCheck = false;

Ah.. this is resolved anyways by `--features=clj_easy.graal_build_time.InitClojureClasses` I forgot to re-enable the tests. Thanks for catching this @pbsds
