From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.goland: full line inference not working
Date: Wed, 16 Apr 2025 21:19:03 +0000
Message-ID: <399315.c2810819742@nixpkgs.nixlore.dev>
In-Reply-To: <399315@nixpkgs.nixlore.dev>
References: <399315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399315#issuecomment-2810819742
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround seems to be to wrap GoLand in a FHS:
```nix
let
  pkgs = import <nixpkgs> { config.allowUnfree = true; };
in
pkgs.buildFHSEnv {
  pname = "goland";
  inherit (pkgs.jetbrains.goland) version meta;
  targetPkgs = pkgs: [ pkgs.jetbrains.goland ];
  runScript = "goland";
}
```
