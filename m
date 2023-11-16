From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deliantra-server: use perl536; fix build
Date: Thu, 16 Nov 2023 21:36:43 +0000
Message-ID: <267659.rc1396375722@nixpkgs.nixlore.dev>
In-Reply-To: <267659.patch.195bf2cb4d9d@nixpkgs.nixlore.dev>
References: <267659@nixpkgs.nixlore.dev> <267659.patch.195bf2cb4d9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267659#discussion_r1396375722
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37637,7 +37637,8 @@ with pkgs;
>    darkplaces = callPackage ../games/darkplaces { };
>  
>    deliantra-server = callPackage ../games/deliantra/server.nix {
> -    stdenv = gcc10StdenvCompat;
> +    # perl538 defines 'struct object' in the sv.h. many conflicts result
> +    stdenv = gcc10StdenvCompat; perl = perl536; perlPackages = perl536Packages;

```suggestion
    stdenv = gcc10StdenvCompat; 
    # perl538 defines 'struct object' in the sv.h. many conflicts result
    perl = perl536;
    perlPackages = perl536Packages;
```
