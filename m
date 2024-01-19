From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 1848->1892
Date: Fri, 19 Jan 2024 02:27:52 +0000
Message-ID: <281812.rc1458203835@nixpkgs.nixlore.dev>
In-Reply-To: <281812.patch.aaa2d4b7387c@nixpkgs.nixlore.dev>
References: <281812@nixpkgs.nixlore.dev> <281812.patch.aaa2d4b7387c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281812#discussion_r1458203835
X-GitHub-Login: newAM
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

```suggestion
    ${lib.optionalString (!static) ''
      mkdir $out/lib
```

Otherwise it's just an empty directory for no reason.
