From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2025-01-19: major updates
Date: Sun, 02 Feb 2025 21:52:49 +0000
Message-ID: <375144.c2629572936@nixpkgs.nixlore.dev>
In-Reply-To: <375144@nixpkgs.nixlore.dev>
References: <375144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375144#issuecomment-2629572936
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 5ec79bb353b156716ce83afcffc4054759806cea `python313Packages.autobahn: fix broken tests` broke the `python3Packages.autobahn.optional-dependencies.all` evaluation on `staging-next` as:

```
$ nix eval --impure --json --expr 'with import ./. {}; python3Packages.autobahn.optional-dependencies.all'
error:
       … while evaluating the attribute 'autobahn.optional-dependencies.all'
         at pkgs/development/python-modules/autobahn/default.nix:86:5:
           85|   optional-dependencies = lib.fix (self: {
           86|     all =
             |     ^
           87|       with self;

       … while evaluating one of the elements to concatenate
         at pkgs/development/python-modules/autobahn/default.nix:88:88:
           87|       with self;
           88|       accelerate ++ compress ++ encryption ++ nvx ++ serialization ++ scram ++ twisted ++ ui;
             |                                                                                        ^
           89|     accelerate = [

       error: expected a list but found a set: { type = "derivation"; LANG = «thunk»; __ignoreNulls = true; __structuredAttrs = false; all = «thunk»; args = «thunk»; buildInputs = «thunk»; builder = «thunk»; cmakeFlags = «thunk»; configureFlags = «thunk»; «49 attributes elided» }
```

For comparison on `master` it works as:

```
$ nix eval --impure --json --expr 'with import ./. {}; python3Packages.autobahn.optional-dependencies.all'
["/nix/store/z0fqjcb3y371gcz2pbvdgjm9j1yfyp4g-python3.12-python-snappy-0.7.3","/nix/store/jb90gdnbiy40dms4dr3aparzdnnx2f86-python3.12-pynacl-1.5.0","/nix/store/ip7rnsssajap2h1xdil0yqkkj1vy5dx9-python3.12-pyopenssl-24.3.0","/nix/store/65l1gxn2lakp65p3x8qi1zmvg79xvzlg-python3.12-qrcode-8.0","/nix/store/abygdanzjx90xq2rzz8xjb7rp3z8np90-python3.12-service-identity-24.2.0","/nix/store/4yj8py190djp65q68zvp6ngqd71wr64c-python3.12-cffi-1.17.1","/nix/store/bn9d0cyg4nxda8x3spjyha846hb7pbpl-python3.12-cbor2-5.6.5","/nix/store/2mwcrbcbgk54y07m9zl5yp434yalgm6w-python3.12-flatbuffers-24.12.23","/nix/store/gs4i6llxz8mxwsh2bg2i1yqf6hskrgsj-python3.12-msgpack-1.1.0","/nix/store/ivj32q6gwf5nb9j4493qwiar271f26a5-python3.12-ujson-5.10.0","/nix/store/q91p9ai87dmwdlr6zz7gy4f551ya4zk3-python3.12-py-ubjson-0.16.1","/nix/store/g9g0h16g0vkkg0yf19ahsi0nj62brfjh-python3.12-argon2-cffi-23.1.0","/nix/store/4yj8py190djp65q68zvp6ngqd71wr64c-python3.12-cffi-1.17.1","/nix/store/kzsn3xl4lnkh8kc9bzr89b1fr8mqk3dy-python3.12-passlib-1.7.4","/nix/store/x3hp0a4yqspha3qxp396a7im4rz8q5l8-python3.12-attrs-24.2.0","/nix/store/0mmm1qg66d0gv4flhdd7hwin8by7im6x-python3.12-twisted-24.11.0","/nix/store/m1bhs0z4dbr05yx69h8q073icpznd8wz-python3.12-zope.interface-6.4.post2","/nix/store/visgbsss0q5g7c5l5szqy3d3gg48vwr8-python3.12-pygobject-3.50.0"]
```
