From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jdk: combine meta.platforms of both packages to fix hydra builds for dependent packages
Date: Fri, 14 Mar 2025 12:09:33 +0000
Message-ID: <389625.rc1995441183@nixpkgs.nixlore.dev>
In-Reply-To: <389625.patch.d1ad3425f977@nixpkgs.nixlore.dev>
References: <389625@nixpkgs.nixlore.dev> <389625.patch.d1ad3425f977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389625#discussion_r1995441183
X-GitHub-Login: usertam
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

This doesn't work as intended, because of `recurseIntoAttrs`; below also

```
nix-repl> legacyPackages.x86_64-linux.semeru-bin.meta.platforms                                                                 
[
  "aarch64-linux"
  "x86_64-linux"
]

nix-repl> legacyPackages.x86_64-darwin.semeru-bin.meta.platforms
[
  "aarch64-darwin"
  "x86_64-darwin"
]
```
