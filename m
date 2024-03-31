From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yesplaymusic: 0.4.7 -> 0.4.8-2
Date: Sun, 31 Mar 2024 16:32:28 +0000
Message-ID: <297735.rc1545730923@nixpkgs.nixlore.dev>
In-Reply-To: <297735.patch.c3bec58e7901@nixpkgs.nixlore.dev>
References: <297735@nixpkgs.nixlore.dev> <297735.patch.c3bec58e7901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297735#discussion_r1545730923
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yesplaymusic/package.nix b/pkgs/by-name/ye/yesplaymusic/package.nix
> @@ -23,24 +23,26 @@
> [...]
>  let
>    pname = "yesplaymusic";
> -  version = "0.4.7";
> +  version = "0.4.8-2";
>  
> -  srcs = {
> +  srcs = let
> +    version' = "0.4.8";

```suggestion
    version' = lib.head (lib.splitString "-" version);
```
