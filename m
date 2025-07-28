From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing libsoup 2.4
Date: Mon, 28 Jul 2025 23:38:07 +0000
Message-ID: <360897.c3130131808@nixpkgs.nixlore.dev>
In-Reply-To: <360897@nixpkgs.nixlore.dev>
References: <360897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360897#issuecomment-3130131808
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chrisheib yes, add `--show-trace` to the command you built your system with.

For testing it, I added `ario` package to my config which depends on `libsoup_2_4`, and I see that in the output:
```console
       … while evaluating derivation 'ario-1.6'
         whose name attribute is located at /nix/store/dr8qabarjnskcjrznp4nc07p5yzwjly5-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'buildInputs' of derivation 'ario-1.6'
         at /nix/store/dr8qabarjnskcjrznp4nc07p5yzwjly5-source/pkgs/stdenv/generic/make-derivation.nix:537:13:

<40 lines omitted>

       error: Package ‘libsoup-2.74.3’ in /nix/store/dr8qabarjnskcjrznp4nc07p5yzwjly5-source/pkgs/development/libraries/libsoup/default.nix:134 is marked as insecure, refusing to evaluate.
```
