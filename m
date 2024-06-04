From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libvorbis 1.3.7 does not build on architecture znver4, NixOS 24.05
Date: Tue, 04 Jun 2024 18:44:19 +0000
Message-ID: <317161.c2148181677@nixpkgs.nixlore.dev>
In-Reply-To: <317161@nixpkgs.nixlore.dev>
References: <317161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317161#issuecomment-2148181677
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I extracted the logic in a `shell.nix` file. Interestingly, this works with `zen3` and lower, but not with `zen4`.
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = [
    (pkgs.libvorbis.overrideAttrs (old: rec {
      NIX_CFLAGS_COMPILE = [ "-march=znver4" "-mtune=znver4" ];
    }))
  ];
}
```
Going to try to bisect based on this...
