From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: withCFlags doesn't work for musl stdenv
Date: Mon, 16 Sep 2024 18:43:30 +0000
Message-ID: <342201.c2353654135@nixpkgs.nixlore.dev>
In-Reply-To: <342201@nixpkgs.nixlore.dev>
References: <342201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342201#issuecomment-2353654135
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is something even simpler that fails:
```
{
  pkgs ?
  import (builtins.fetchTarball {
    name = "nixos-unstable";
    url = https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz;
  }) {
      overlays = [
        (self: super: {
          stdenv = super.withCFlags ["-fno-plt"] super.stdenv;
        })
      ];
    },
}:
pkgs.pkgsMusl.python3
```
