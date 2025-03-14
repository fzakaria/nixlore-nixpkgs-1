From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jdk: combine meta.platforms of both packages to fix hydra builds for dependent packages
Date: Fri, 14 Mar 2025 14:44:41 +0000
Message-ID: <389625.rc1995712649@nixpkgs.nixlore.dev>
In-Reply-To: <389625.rc1995441183@nixpkgs.nixlore.dev>
References: <389625@nixpkgs.nixlore.dev> <389625.rc1995441183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389625#discussion_r1995712649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
> @@ -46,21 +65,25 @@ with pkgs;
> [...]
> +        let
> +          temurinLinux = callPackage ../development/compilers/temurin-bin/jdk-linux.nix { };
> +          temurinDarwin = callPackage ../development/compilers/temurin-bin/jdk-darwin.nix { };
> +        in
> +        if stdenv.hostPlatform.isLinux then
> +          (mergeMetaPlatforms temurinLinux temurinDarwin)
> +        else
> +          (mergeMetaPlatforms temurinDarwin temurinLinux)

fixed it by mapping through the attrs members

```
nix-repl> temurin-bin.meta.platforms
[
  "aarch64-linux"
  "powerpc64le-linux"
  "riscv64-linux"
  "x86_64-linux"
  "aarch64-darwin"
  "x86_64-darwin"
]

nix-repl> temurin-bin-23.meta.platforms
[
  "aarch64-linux"
  "powerpc64le-linux"
  "riscv64-linux"
  "x86_64-linux"
  "aarch64-darwin"
  "x86_64-darwin"
]
```
