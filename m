From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: enable Clang-based builds of jdk{11,17,19,20,21,22}
Date: Mon, 03 Jun 2024 03:32:24 +0000
Message-ID: <316300.c2144212176@nixpkgs.nixlore.dev>
In-Reply-To: <316300@nixpkgs.nixlore.dev>
References: <316300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316300#issuecomment-2144212176
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenJDK 17, 20, 21, and 22 built fine, however I encountered errors building OpenJDK 11 and 19.

This is the flake I used for testing:
```nix
{
  inputs.nixpkgs.url = "github:nessdoor/nixpkgs/openjdk-clang";
  outputs = { nixpkgs, ... }:
    let
      pkgs = import nixpkgs {
        system = "x86_64-linux";
        config.allowInsecurePredicate = pkg:
          nixpkgs.lib.hasPrefix "openjdk" pkg.pname;
      };
    in
    {
      packages.x86_64-linux = {
        openjdk11 = pkgs.openjdk11.override { stdenv = pkgs.clangStdenv; };
        openjdk17 = pkgs.openjdk17.override { stdenv = pkgs.clangStdenv; };
        openjdk19 = pkgs.openjdk19.override { stdenv = pkgs.clangStdenv; };
        openjdk20 = pkgs.openjdk20.override { stdenv = pkgs.clangStdenv; };
        openjdk21 = pkgs.openjdk21.override { stdenv = pkgs.clangStdenv; };
        openjdk22 = pkgs.openjdk22.override { stdenv = pkgs.clangStdenv; };
      };
    };
}
```

Here are the logs for [openjdk11](https://files.inx.moe/2024/06/02/openjdk11.log) and [openjdk19](https://files.inx.moe/2024/06/02/openjdk19.log).
