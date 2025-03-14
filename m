From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: when building with js backend, output jsexe directory alongside executable
Date: Fri, 14 Mar 2025 01:53:05 +0000
Message-ID: <383528.rc1994550220@nixpkgs.nixlore.dev>
In-Reply-To: <383528.patch.a6aabc498c45@nixpkgs.nixlore.dev>
References: <383528@nixpkgs.nixlore.dev> <383528.patch.a6aabc498c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383528#discussion_r1994550220
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -694,6 +713,15 @@ stdenv.mkDerivation ({
> [...]
>      cp -r dist/build "$installIntermediatesDir"
>      runHook postInstallIntermediates
> +
> +    ${optionalString jsexe.shouldSymlink ''
> +      if [ -d ${binDir} ]; then
> +        for exeDir in $installIntermediatesDir/build/*; do
> +          exe=$(basename $exeDir)
> +          (cd ${binDir} && ln -s $exeDir/$exe.jsexe)

Note in the sample output this is pointing to inside the same nix store path. 
Is it worth instead using something like `../../$installIntermediatesDir/build/$exe/$exe.jsexe` when `(enableSeparateBinOutput || enableSeparateIntermediatesOutput) == false` to save space in the symlink path ?
