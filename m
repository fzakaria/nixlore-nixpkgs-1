From: "dan-smetana" <dan-smetana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] JetBrains Runtime Update
Date: Mon, 06 Nov 2023 01:01:02 +0000
Message-ID: <265559.rc1382692692@nixpkgs.nixlore.dev>
In-Reply-To: <265559.rc1382562920@nixpkgs.nixlore.dev>
References: <265559@nixpkgs.nixlore.dev> <265559.rc1382562920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265559#discussion_r1382692692
X-GitHub-Login: dan-smetana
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

Isn't reflink auto the default now? 

>   cp and install now default to copy-on-write (COW) if available.

https://lists.gnu.org/archive/html/coreutils/2021-09/msg00113.html
