From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jdk: combine meta.platforms of both packages to fix hydra builds for dependent packages
Date: Fri, 14 Mar 2025 12:05:48 +0000
Message-ID: <389625.rc1995436465@nixpkgs.nixlore.dev>
In-Reply-To: <389625.rc1995431276@nixpkgs.nixlore.dev>
References: <389625@nixpkgs.nixlore.dev> <389625.rc1995431276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389625#discussion_r1995436465
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
> @@ -7,27 +7,46 @@ with pkgs;
> [...]
> -        // {
> -          headless = openjdk.override { headless = true; };
> -        };
> -
> +        if stdenv.hostPlatform.isLinux then
> +          (mergeMetaPlatforms openjdkLinux openjdkDarwin)
> +        else
> +          (mergeMetaPlatforms openjdkDarwin openjdkLinux);

And result should be

```
nix-repl> :lf .                                                                                                                 
Added 17 variables.

nix-repl> legacyPackages.x86_64-linux.openjdk.meta.platforms                                                                    
[
  "i686-linux"
  "x86_64-linux"
  "aarch64-linux"
  "armv7l-linux"
  "armv6l-linux"
  "powerpc64le-linux"
  "riscv64-linux"
  "aarch64-darwin"
  "x86_64-darwin"
]

nix-repl> legacyPackages.x86_64-darwin.openjdk.meta.platforms                                                                   
[
  "aarch64-darwin"
  "aarch64-linux"
  "x86_64-darwin"
  "x86_64-linux"
  "i686-linux"
  "armv7l-linux"
  "armv6l-linux"
  "powerpc64le-linux"
  "riscv64-linux"
]

nix-repl> legacyPackages.x86_64-darwin.openjdk_headless.meta.platforms  
[
  "aarch64-darwin"
  "aarch64-linux"
  "x86_64-darwin"
  "x86_64-linux"
  "i686-linux"
  "armv7l-linux"
  "armv6l-linux"
  "powerpc64le-linux"
  "riscv64-linux"
]

nix-repl> legacyPackages.x86_64-linux.openjdk_headless.meta.platforms  
[
  "i686-linux"
  "x86_64-linux"
  "aarch64-linux"
  "armv7l-linux"
  "armv6l-linux"
  "powerpc64le-linux"
  "riscv64-linux"
  "aarch64-darwin"
  "x86_64-darwin"
]
```
