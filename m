From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor -> add platforms
Date: Sat, 18 Jan 2025 00:12:26 +0000
Message-ID: <373494.rc1920889006@nixpkgs.nixlore.dev>
In-Reply-To: <373494.patch.794bcfa10244@nixpkgs.nixlore.dev>
References: <373494@nixpkgs.nixlore.dev> <373494.patch.794bcfa10244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373494#discussion_r1920889006
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -19,20 +23,34 @@ let
> [...]
>    ];
>  
> -  src = sources.${stdenvNoCC.hostPlatform.system};
> +  src = sources.${buildPlatform.system};
>  
>    appimageContents = appimageTools.extractType2 {
>      inherit version pname src;
> +    src = source;

```suggestion
```
