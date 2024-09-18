From: "dyegoaurelio" <dyegoaurelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.32.0 -> 0.33.0
Date: Wed, 18 Sep 2024 19:22:51 +0000
Message-ID: <341170.c2359237471@nixpkgs.nixlore.dev>
In-Reply-To: <341170@nixpkgs.nixlore.dev>
References: <341170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341170#issuecomment-2359237471
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aykevl I'm running nixos.

with tinygo from nixpkgs I get this while trying to compile go 1.23 projects

```

[nix-shell:~/tmp/go-test]$ GOOS=js GOARCH=wasm tinygo build -o out.wasm cmd/wasm/main.go
# internal/itoa

```


I created this simple derivation to just grab the binary from github

```
{ stdenv, fetchurl, lib }:

let
  version = "0.33.0";

in

stdenv.mkDerivation {
  name = "tinygo-${version}-bin";
  version = version;

  src = fetchurl {
    url = "https://github.com/tinygo-org/tinygo/releases/download/v${version}/tinygo${version}.linux-amd64.tar.gz";
    sha256 = "sha256:14ds89d7h2id1msrxabzlgh56nk4qbfr4r081j7vgv598pvyyad5";
  };

  unpackPhase = ''
    tar -xzf $src
  '';

  installPhase = ''
    mkdir -p $out/bin
    cp -r tinygo/* $out/
  '';

  meta = with lib; {
    description = "TinyGo version ${version}, a Go compiler for small places, based on the Go programming language but designed for microcontrollers, WebAssembly, and command-line tools.";
    homepage = "https://tinygo.org";
    license = licenses.bsd3;
    platforms = platforms.linux;
    maintainers = with maintainers; [ ];
  };
}


```

it compiles just fine using this package.

I think it's related so some of the folders we're removing before compilation in the nix package
