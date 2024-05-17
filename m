From: "crftbt" <crftbt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greetd: 0.9.0 -> 0.10.0
Date: Fri, 17 May 2024 16:33:17 +0000
Message-ID: <312468.rc1605283753@nixpkgs.nixlore.dev>
In-Reply-To: <312468.rc1605250349@nixpkgs.nixlore.dev>
References: <312468@nixpkgs.nixlore.dev> <312468.rc1605250349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312468#discussion_r1605283753
X-GitHub-Login: crftbt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/greetd/default.nix b/pkgs/applications/display-managers/greetd/default.nix
> @@ -8,13 +8,13 @@
> [...]
>      owner = "~kennylevinsen";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-w68iKabVVIHB+ujCd5q+L4T6+Tfqedou3wXOuMGi6aw=";
> +    sha256 = "sha256-QFxE5c4XDOBa3rKpUFur6xOG+5m0NSCOWo7960ZWEow=";
>    };
>  
>    cargoHash = "sha256-vn1ih4YXsltR1zdy7BzS3CSJO9Uewx/654lRTSkWV0k=";

I put this new edited default.nix (with 0.10.0 and blank sh256 string) in a new tmp directory and ran the command ```nix-build -A greetd``` but it throws an error about ```rustPlatform```

```
[nixos@nixos:~/tmp]$ nix-build -A greetd
error: cannot evaluate a function that has an argument without a value ('rustPlatform')
       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/language/constructs.html#functions.

       at /home/nixos/tmp/default.nix:1:3:

            1| { rustPlatform
             |   ^
            2| , lib
```
