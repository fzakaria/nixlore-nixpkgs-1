From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] JetBrains Runtime Update
Date: Sun, 05 Nov 2023 12:07:09 +0000
Message-ID: <265559.rc1382562920@nixpkgs.nixlore.dev>
In-Reply-To: <265559.patch.bdf519bec1f6@nixpkgs.nixlore.dev>
References: <265559@nixpkgs.nixlore.dev> <265559.patch.bdf519bec1f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265559#discussion_r1382562920
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
> @@ -64,8 +64,8 @@ openjdk17.overrideAttrs (oldAttrs: rec {
>    buildPhase = ''
>      runHook preBuild
>  
> -    mkdir -p jcef_linux_${arch}/jmods
> -    cp ${jetbrains.jcef}/* jcef_linux_${arch}/jmods
> +    mkdir -p jcef_linux_${arch}/
> +    cp -r ${jetbrains.jcef}/* jcef_linux_${arch}/

```suggestion
    cp -r --reflink=auto ${jetbrains.jcef}/* jcef_linux_${arch}/
```
