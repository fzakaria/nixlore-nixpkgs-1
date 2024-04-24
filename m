From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: unstable-2021-07-30 -> 0.5.5
Date: Wed, 24 Apr 2024 05:12:25 +0000
Message-ID: <271534.rc1577263768@nixpkgs.nixlore.dev>
In-Reply-To: <271534.patch.a9c6372eba7a@nixpkgs.nixlore.dev>
References: <271534@nixpkgs.nixlore.dev> <271534.patch.a9c6372eba7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271534#discussion_r1577263768
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
> @@ -3,38 +3,50 @@
> [...]
> -
> -  installPhase = ''
> -    install -Dm755 c3c $out/bin/c3c
> -    cp -r lib $out
> +    runHook postCheck
>    '';
>  
>    meta = with lib; {

If we can't resolve the test failures in this PR, this should just be marked broken on anything other than x86_64-linux, i.e.
```suggestion
  meta = with lib; {
    broken = !(llvmPackages.stdenv.isx86_64 && llvmPackages.stdenv.isLinux);
```
