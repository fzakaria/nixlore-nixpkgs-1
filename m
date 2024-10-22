From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix indentation in strings
Date: Tue, 22 Oct 2024 18:05:21 +0000
Message-ID: <350296.rc1811168702@nixpkgs.nixlore.dev>
In-Reply-To: <350296.patch.68927918d0ff@nixpkgs.nixlore.dev>
References: <350296@nixpkgs.nixlore.dev> <350296.patch.68927918d0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350296#discussion_r1811168702
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -94,12 +94,13 @@ stdenv.mkDerivation (rec {
> [...]
> -    + '' install
> -    wrapProgram $out/bin/ponyc \
> -      --prefix PATH ":" "${stdenv.cc}/bin" \
> -      --set-default CC "$CC" \
> -      --prefix PONYPATH : "${lib.makeLibraryPath [ pcre2 openssl (placeholder "out") ]}"
> -  '';
> +    + ''
> +      install

```suggestion
      make config=release prefix=$out ${lib.optionalString stdenv.hostPlatform.isDarwin ("bits=64 " + (lib.optionalString (!lto) "lto=no "))} install
```

Though the maintainer should probably refactor it to use default `installPhase` + `installFlags` + `postInstall`. cc @kamilchm @patternspandemic @redvers
