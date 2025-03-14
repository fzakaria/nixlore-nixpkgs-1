From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jdk: combine meta.platforms of both packages to fix hydra builds for dependent packages
Date: Fri, 14 Mar 2025 12:01:05 +0000
Message-ID: <389625.rc1995431276@nixpkgs.nixlore.dev>
In-Reply-To: <389625.patch.d1ad3425f977@nixpkgs.nixlore.dev>
References: <389625@nixpkgs.nixlore.dev> <389625.patch.d1ad3425f977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389625#discussion_r1995431276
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

Per above suggestions I would rewrite as

```nix
mkLinuxDarwin =
  linux: darwin:
  if stdenv.hostPlatform.isLinux then
    mergeMetaPlatforms linux darwin
  else
    mergeMetaPlatforms darwin linux;

mkOpenjdk =
  featureVersion:
  let
    openjdkLinux = callPackage ../development/compilers/openjdk/generic.nix { inherit featureVersion; };
    openjdkDarwin = callPackage ../development/compilers/zulu/${featureVersion}.nix { };
    mkHeadless = jdk: jdk.override (lib.optionalAttrs stdenv.hostPlatform.isLinux { headless = true; });
    mkWithHeadless = jdk: other: jdk // { headless = mergeMetaPlatforms (mkHeadless jdk) other; };
  in
  mkLinuxDarwin (mkWithHeadless openjdkLinux openjdkDarwin) (
    mkWithHeadless openjdkDarwin openjdkLinux
  );
```
