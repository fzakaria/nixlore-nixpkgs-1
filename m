From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimap2: cleanup and add correct 32-bit ARM flag
Date: Sat, 05 Jul 2025 14:34:23 +0000
Message-ID: <422475.rc2187331703@nixpkgs.nixlore.dev>
In-Reply-To: <422475.patch.efd27f4846fc@nixpkgs.nixlore.dev>
References: <422475@nixpkgs.nixlore.dev> <422475.patch.efd27f4846fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422475#discussion_r2187331703
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minimap2/package.nix b/pkgs/by-name/mi/minimap2/package.nix
> @@ -18,24 +21,36 @@ stdenv.mkDerivation rec {
> [...]
>    installPhase = ''
> -    mkdir -p $out/bin
> -    cp minimap2 $out/bin
> -    mkdir -p $out/share/man/man1
> -    cp minimap2.1 $out/share/man/man1
> +    runHook preInstall
> +    install -m755 -Dt $out/bin minimap2
> +    install -m644 -Dt $out/share/man/man1 minimap2.1

```suggestion
    installManPage minimap2.1
```

Need `installShellFiles`
