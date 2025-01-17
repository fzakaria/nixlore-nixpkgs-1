From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor -> add platforms
Date: Fri, 17 Jan 2025 04:32:53 +0000
Message-ID: <373494.rc1919538491@nixpkgs.nixlore.dev>
In-Reply-To: <373494.rc1919537901@nixpkgs.nixlore.dev>
References: <373494@nixpkgs.nixlore.dev> <373494.rc1919537901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373494#discussion_r1919538491
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -19,11 +21,21 @@ let
> [...]
>    supportedPlatforms = [
>      "x86_64-linux"
>      "aarch64-linux"
> +    "x86_64-darwin"
> +    "aarch64-darwin"
>    ];
>  
>    src = sources.${stdenvNoCC.hostPlatform.system};

Also, change `appImageContents` below to read:
```sh
  appimageContents = appimageTools.extractType2 {
    inherit version pname;
  src = source;
  };
