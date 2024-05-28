From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libcxx: remove option for external libcxx
Date: Tue, 28 May 2024 17:50:38 +0000
Message-ID: <315286.rc1617689651@nixpkgs.nixlore.dev>
In-Reply-To: <315286.patch.490b77108a02@nixpkgs.nixlore.dev>
References: <315286@nixpkgs.nixlore.dev> <315286.patch.490b77108a02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315286#discussion_r1617689651
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -50,9 +36,8 @@ let
>        cp -r ${monorepoSrc}/third-party "$out"
>      '') + ''
>        cp -r ${monorepoSrc}/runtimes "$out"
> -    '' + (lib.optionalString (cxxabi == null) ''
>        cp -r ${monorepoSrc}/libcxxabi "$out"
> -    '')) else src;
> +    '') else src;

nit: I know these bits predate your changes but would you mind merging the unconditional/>=14 snippets so we have fewer `optionalString ...`s?

i.e.:
```nix
  src' = if monorepoSrc != null then
    runCommand "${pname}-src-${version}" {} (''
      mkdir -p "$out/llvm"
      cp -r ${monorepoSrc}/libcxx "$out"
      cp -r ${monorepoSrc}/libcxxabi "$out"
      cp -r ${monorepoSrc}/llvm/cmake "$out/llvm"
      cp -r ${monorepoSrc}/llvm/utils "$out/llvm"
      cp -r ${monorepoSrc}/runtimes "$out"
    '' + (lib.optionalString (lib.versionAtLeast release_version "14") ''
      cp -r ${monorepoSrc}/cmake "$out"
      cp -r ${monorepoSrc}/third-party "$out"
    '')) else src;
```
