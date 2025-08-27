From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.addMetaAttrs: use overrideAttrs when available
Date: Wed, 27 Aug 2025 20:33:32 +0000
Message-ID: <423615.c3229662632@nixpkgs.nixlore.dev>
In-Reply-To: <423615@nixpkgs.nixlore.dev>
References: <423615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423615#issuecomment-3229662632
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meta.position` is :sparkles: special :sparkles: in that it [gets ~unconditionally overridden in `check-meta`](https://github.com/NixOS/nixpkgs/blob/d92bfd5feb7bc6d9be3022fcfd9d674bff14fc2d/pkgs/stdenv/generic/check-meta.nix#L617):

```nix
nix-repl> ((lib.addMetaAttrs {position = "meow";} pkgs.hello).overrideAttrs {a = 1;}).meta.position
"/home/winter/src/nixpkgs/pkgs/by-name/he/hello/package.nix:47"

nix-repl> ((lib.addMetaAttrs {license = "meow";} pkgs.hello).overrideAttrs {a = 1;}).meta.license
"meow"
```

The way around this is to override the `pos` attr instead, which is [used in `mkDerivationSimple` to set the value of `meta.position`](https://github.com/NixOS/nixpkgs/blob/605190d4803872c08e860892a5a785684259a764/pkgs/stdenv/generic/make-derivation.nix#L729-L737):

```nix
nix-repl> ((pkgs.hello.overrideAttrs {pos = "meow";})).meta.position
error:
       … while evaluating the attribute 'meta.position'
         at /home/winter/src/nixpkgs/pkgs/stdenv/generic/check-meta.nix:616:7:
          615|     // optionalAttrs (pos != null) {
          616|       position = pos.file + ":" + toString pos.line;
             |       ^
          617|     }

       … while selecting 'file'
         at /home/winter/src/nixpkgs/pkgs/stdenv/generic/check-meta.nix:616:22:
          615|     // optionalAttrs (pos != null) {
          616|       position = pos.file + ":" + toString pos.line;
             |                      ^
          617|     }

       error: expected a set but found a string: "meow"
```
