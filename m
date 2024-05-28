From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmake create has bug
Date: Tue, 28 May 2024 02:34:35 +0000
Message-ID: <314313.c2134252094@nixpkgs.nixlore.dev>
In-Reply-To: <314313@nixpkgs.nixlore.dev>
References: <314313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314313#issuecomment-2134252094
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I must change shell.nix to make it work:
```nix
{ pkgs ? import <nixpkgs> { } }:

with pkgs;
mkShell {
  name = "hello";
  buildInputs = [
    xmake
  ];
  shellHook = ''
    LD=$CC
  '';
}
```
