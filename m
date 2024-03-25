From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frankenphp: 1.1.0 -> 1.1.2
Date: Mon, 25 Mar 2024 11:31:22 +0000
Message-ID: <297649.c2017797526@nixpkgs.nixlore.dev>
In-Reply-To: <297649@nixpkgs.nixlore.dev>
References: <297649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297649#issuecomment-2017797526
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WTH ? Checksum mismatch ?!

I can build it locally!

```
frankenphp> buildPhase completed in 46 seconds
frankenphp> Running phase: installPhase
frankenphp> Running phase: fixupPhase
frankenphp> shrinking RPATHs of ELF executables and libraries in /nix/store/p0g4hp6jfgbda497b4pppkxxsfl8y9qg-frankenphp-1.1.2
frankenphp> shrinking /nix/store/p0g4hp6jfgbda497b4pppkxxsfl8y9qg-frankenphp-1.1.2/bin/.frankenphp-wrapped
frankenphp> shrinking /nix/store/p0g4hp6jfgbda497b4pppkxxsfl8y9qg-frankenphp-1.1.2/bin/frankenphp
frankenphp> checking for references to /build/ in /nix/store/p0g4hp6jfgbda497b4pppkxxsfl8y9qg-frankenphp-1.1.2...
frankenphp> patching script interpreter paths in /nix/store/p0g4hp6jfgbda497b4pppkxxsfl8y9qg-frankenphp-1.1.2
frankenphp> stripping (with command strip and flags -S -p) in  /nix/store/p0g4hp6jfgbda497b4pppkxxsfl8y9qg-frankenphp-1.1.2/lib /nix/store/p0g4hp6jfgbda497b4pppkxxsfl8y9qg-frankenphp-1.1.2/bin
❯ ./result/bin/frankenphp --version
FrankenPHP 1.1.2 PHP 8.2.17 Caddy v2.7.6 h1:w0NymbG2m9PcvKWsrXO6EEkY9Ru4FJK8uQbYcev1p3A=
~/C/N/nixpkgs > frankenphp-update-1.1.1 ❯     
```

And:

```
❯ nix build .#frankenphp -L
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
frankenphp> Running phase: unpackPhase
frankenphp> unpacking source archive /nix/store/5wa0dqmimj34hi9ly9b5p94ycrbpij4j-source
frankenphp> source root is source/caddy
frankenphp> Running phase: patchPhase
frankenphp> Running phase: updateAutotoolsGnuConfigScriptsPhase
frankenphp> Running phase: configurePhase
frankenphp> Running phase: buildPhase
frankenphp> buildPhase completed in 46 seconds
frankenphp> Running phase: installPhase
error: hash mismatch in fixed-output derivation '/nix/store/m4clwlfrq4377kv4rrrmjzf7dwyjxgv2-frankenphp-1.1.2-go-modules.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-pYjn3JwnzJBS2zCxKFux1zYOQoiZePKvie859awQeUk=
error: 1 dependencies of derivation '/nix/store/byv6y8d8x8nygy69y2hkk11wp9l2mnck-frankenphp-1.1.2.drv' failed to build
~/C/N/nixpkgs > frankenphp-update-1.1.1 +1 -1 [!] ✘    
```
