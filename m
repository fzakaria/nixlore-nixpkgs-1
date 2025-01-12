From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pshash: init at 0.1.14.6
Date: Sun, 12 Jan 2025 03:08:58 +0000
Message-ID: <371852.rc1912353175@nixpkgs.nixlore.dev>
In-Reply-To: <371852.patch.68937e3e06ec@nixpkgs.nixlore.dev>
References: <371852@nixpkgs.nixlore.dev> <371852.patch.68937e3e06ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371852#discussion_r1912353175
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/pshash/package.nix b/pkgs/by-name/ps/pshash/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  nativeBuildInputs = [ ghc ];
> +  buildPhase = ''
> +    ghc app/Main.hs -no-keep-o-files -no-keep-hi-files -o pshash
> +  '';
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv pshash $out/bin/
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    install -Dm755 pshash -t $out/bin

    runHook postInstall
  '';
```
See https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases. Also do the same for `buildPhase`

Try using [`haskellPackages.mkDerivation`](https://nixos.org/manual/nixpkgs/stable/#haskell) instead to reduce boilerplate code
