From: "Ben-Miller0" <Ben-Miller0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: avrlibc
Date: Mon, 25 Nov 2024 18:26:01 +0000
Message-ID: <357993.c2498745077@nixpkgs.nixlore.dev>
In-Reply-To: <357993@nixpkgs.nixlore.dev>
References: <357993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357993#issuecomment-2498745077
X-GitHub-Login: Ben-Miller0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this flake works
```
{
  description = "Avr Dev Env";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }:
    {
      devShell."x86_64-linux" =
        let
          pkgs = import nixpkgs {
            system = "x86_64-linux";
          };
          avr = with pkgs.pkgsCross.avr; [
            stdenv.cc
            stdenv.cc.libc
          ];
        in
        pkgs.mkShell {
          name = "Wearables-shell";
          buildInputs = avr;
          nativeBuildInputs = with pkgs; [ avrdude ];
        };
    };
}
```
