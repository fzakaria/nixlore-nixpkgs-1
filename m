From: "tad-lispy" <tad-lispy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discourse: Fails to build in `master` due to `ruby3.2-google-protobuf-4.27.2`
Date: Wed, 26 Feb 2025 20:27:25 +0000
Message-ID: <380220.c2686117882@nixpkgs.nixlore.dev>
In-Reply-To: <380220@nixpkgs.nixlore.dev>
References: <380220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380220#issuecomment-2686117882
X-GitHub-Login: tad-lispy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @bgamari! I just ran into this while trying to setup a discourse server. Using your commits I managed to apply a patch and got it working. For others who might struggle, below is my NixOS module for Discourse.

``` nix
{ config, lib, pkgs, inputs, ... }:

let
  fqdn = "example.com";

  nixpkgs-patched = pkgs.applyPatches {
    src = pkgs.path;
    patches = [
      ./discourse-protobuf.patch # from https://github.com/bgamari/nixpkgs/commit/76880d1d022e58562d30d32fc6e50828e2440384.patch
    ];
  };
  pkgs-patched = import nixpkgs-patched { system = pkgs.system; };
in {
  services.discourse = {
    enable = true;
    package = pkgs-patched.discourse;
    hostname = fqdn;
    admin = {
      email = "me@example.com";
      username = "tad-lispy";
      fullName = "Tad Lispy";
      passwordFile = "/etc/nixos/secrets/tlsc-admin-password";
    };
    secretKeyBaseFile = "/etc/nixos/secrets/tlsc-secret-key-base";
    database.ignorePostgresqlVersion = true;
  };
}
```

Guess it would make sense to notify the maintainer @talyz.
