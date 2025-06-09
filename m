From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacebar: refactor package definitions
Date: Mon, 09 Jun 2025 17:07:47 +0000
Message-ID: <415363.rc2136097011@nixpkgs.nixlore.dev>
In-Reply-To: <415363.patch.f9367aa88d89@nixpkgs.nixlore.dev>
References: <415363@nixpkgs.nixlore.dev> <415363.patch.f9367aa88d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415363#discussion_r2136097011
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacebar/package.nix b/pkgs/by-name/sp/spacebar/package.nix
> @@ -21,17 +21,17 @@ stdenv.mkDerivation rec {
> [...]
>    installPhase = ''
> -    mkdir -p $out/bin
> -    mkdir -p $out/share/man/man1/
> -    cp ./bin/spacebar $out/bin/spacebar
> -    cp ./doc/spacebar.1 $out/share/man/man1/spacebar.1
> +    runHook preInstall
> +    install -Dm555 ./bin/spacebar $out/bin/spacebar
> +    install -Dm644 ./doc/spacebar.1 $out/share/man/man1/spacebar.1

```suggestion
    installManpage ./doc/spacebar.1
```

Add `installShellFiles` to `nativeBuildInputs`
