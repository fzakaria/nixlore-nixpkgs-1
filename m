From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corefonts: fix macOS build
Date: Fri, 10 Nov 2023 10:30:19 +0000
Message-ID: <265716.rc1389219777@nixpkgs.nixlore.dev>
In-Reply-To: <265716.patch.54cf6849c9e8@nixpkgs.nixlore.dev>
References: <265716@nixpkgs.nixlore.dev> <265716.patch.54cf6849c9e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265716#discussion_r1389219777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/corefonts/default.nix b/pkgs/data/fonts/corefonts/default.nix
> @@ -39,9 +39,11 @@ stdenv.mkDerivation {
> [...]
>  
>      # rename to more standard names
> +    # handle broken macOS file-system
>      mv andalemo.ttf  Andale_Mono.ttf
>      mv ariblk.ttf    Arial_Black.ttf
> -    mv arial.ttf     Arial.ttf
> +    mv arial.ttf         Arial.ttf.tmp
> +    mv Arial.ttf.tmp     Arial.ttf

```suggestion
    mv arial.ttf     Arial.ttf.tmp
    mv Arial.ttf.tmp Arial.ttf
```
