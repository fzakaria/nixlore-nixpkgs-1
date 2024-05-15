From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2023.12.1+402 -> 2024.04.1+738
Date: Wed, 15 May 2024 18:43:15 +0000
Message-ID: <310127.rc1602099135@nixpkgs.nixlore.dev>
In-Reply-To: <310127.rc1594736645@nixpkgs.nixlore.dev>
References: <310127@nixpkgs.nixlore.dev> <310127.rc1594736645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310127#discussion_r1602099135
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -183,6 +184,11 @@ in
>  
>        unzip -q ${mathJaxSrc} -d dependencies/mathjax-27
>  
> +     # As of Chocolate Cosmos, node 18.19.1 is used for runtime
> +     # 18.18.2 is still used for build
> +     # see https://github.com/rstudio/rstudio/commit/facb5cf1ab38fe77813aaf36590804e4f865d780
> +     mkdir -p dependencies/common/node/18.19.1

Tried again, and yes, without it, I get this error:

```
       > -- Installing: /nix/store/lx1nq63gj2m9ccj684lvcygq7a6fhg2g-RStudio-2024.04.1+748/lib/rstudio/./resources/mathjax-27/mathjax-27/localization/tr/tr.js
       > CMake Error at src/cpp/session/cmake_install.cmake:266 (file):
       >   file INSTALL cannot find "/build/source/dependencies/common/node/18.19.1":         
       >   No such file or directory.                                                         
       > Call Stack (most recent call first):                                                 
       >   src/cpp/cmake_install.cmake:54 (include)                                           
       >   src/cmake_install.cmake:48 (include)                                               
       >   cmake_install.cmake:68 (include)                                                   
       >                                                                                      
       >                                                                                      
       > make: *** [Makefile:120: install] Error 1
       For full logs, run 'nix log /nix/store/9yiryfyqhbjcnrw2k3r0w41q51wnaa3j-RStudio-2024.04.1+748.drv'.
```
