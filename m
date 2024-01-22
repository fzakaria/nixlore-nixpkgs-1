From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: unbreak on x86_64-darwin
Date: Mon, 22 Jan 2024 02:56:16 +0000
Message-ID: <282727.rc1461302959@nixpkgs.nixlore.dev>
In-Reply-To: <282727.patch.c086ed061324@nixpkgs.nixlore.dev>
References: <282727@nixpkgs.nixlore.dev> <282727.patch.c086ed061324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282727#discussion_r1461302959
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/libcxx/default.nix b/pkgs/development/compilers/llvm/17/libcxx/default.nix
> @@ -41,12 +41,21 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" ] ++ lib.optional (!headersOnly) "dev";
>  
>    prePatch = ''
> -    cd ../${basename}
> -    chmod -R u+w .
> +    cd ..
> +    chmod -R u+w ${basename}

```suggestion
    cd ../${basename}
    chmod -R u+w .
```
