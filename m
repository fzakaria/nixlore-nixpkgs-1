From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: fix browser biometrics
Date: Wed, 12 Feb 2025 10:02:08 +0000
Message-ID: <374068.rc1952337903@nixpkgs.nixlore.dev>
In-Reply-To: <374068.patch.f7bae0c98eef@nixpkgs.nixlore.dev>
References: <374068@nixpkgs.nixlore.dev> <374068.patch.f7bae0c98eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374068#discussion_r1952337903
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -154,7 +158,11 @@ buildNpmPackage rec {
>    installPhase = ''
>      runHook preInstall
>  
> -    mkdir $out
> +    mkdir -p $out/bin
> +    cp -r apps/desktop/desktop_native/target/release/desktop_proxy $out/bin

```suggestion
    install -Dm755 -t $out/bin apps/desktop/desktop_native/target/release/desktop_proxy
```
