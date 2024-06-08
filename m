From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get julia working on aarch64-darwin
Date: Sat, 08 Jun 2024 19:23:51 +0000
Message-ID: <317900.rc1632095387@nixpkgs.nixlore.dev>
In-Reply-To: <317900.patch.cb69395a4120@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev> <317900.patch.cb69395a4120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900#discussion_r1632095387
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
> @@ -50,27 +59,39 @@ stdenv.mkDerivation rec {
> [...]
>      done
> -  '';
> +  '');
>  
>    # tests are flaky for aarch64-linux on hydra
> -  doInstallCheck = if (lib.versionOlder version "1.10") then !stdenv.hostPlatform.isAarch64 else true;
> +  # some tests not working on aarch64-darwin for unrelated reasons
> +  doInstallCheck = if (lib.versionOlder version "1.10") then (stdenv.isLinux && !stdenv.hostPlatform.isAarch64) else stdenv.isLinux;

```suggestion
  doInstallCheck = stdenv.hostPlatform.isLinux && (lib.versionAtLeast version "1.10" || !stdenv.hostPlatform.isAarch64);
```

Let's simplify the logic a bit.
