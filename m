From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ocamlPackages.eio_posix
Date: Fri, 05 Apr 2024 16:58:59 +0000
Message-ID: <301174.c2040265400@nixpkgs.nixlore.dev>
In-Reply-To: <301174@nixpkgs.nixlore.dev>
References: <301174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301174#issuecomment-2040265400
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`preadv` and `pwritev` were added in 11.0. It should use `overrideSDK stdenv { darwinMinVersion = "11.0"; darwinSdkVersion = "11.0"; }` to override the stdenv to use the 11.0 SDK with an 11.0 deployment target.

Edit: It uses `buildDunePackage`, so probably something like (untested):

```nix
let
  buildDunePackage' = buildDunePackage.override {
    stdenv =
      if stdenv.isDarwin then
        overrideSDK stdenv { darwinMinVersion = "11.0"; darwinSdkVersion = "11.0"; }
      else
        else;
  };
in
buildDunePackage' { # etc
```
