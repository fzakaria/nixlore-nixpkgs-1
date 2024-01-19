From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 1848->1892
Date: Fri, 19 Jan 2024 13:39:04 +0000
Message-ID: <281812.rc1459022198@nixpkgs.nixlore.dev>
In-Reply-To: <281812.rc1458203835@nixpkgs.nixlore.dev>
References: <281812@nixpkgs.nixlore.dev> <281812.rc1458203835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281812#discussion_r1459022198
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -105,15 +111,26 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
>    installPhase = ''
>      runHook preInstall
>  
>      mkdir -p $out/bin
> +    mkdir $out/lib
> +    ${lib.optionalString (!static) ''

nice catch
