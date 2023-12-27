From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error message: ... while calling the 'head' builtin
Date: Wed, 27 Dec 2023 19:28:40 +0000
Message-ID: <274798.c1870571763@nixpkgs.nixlore.dev>
In-Reply-To: <274798@nixpkgs.nixlore.dev>
References: <274798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274798#issuecomment-1870571763
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So which channel was it on (better with exact commit) ?
From your description:
```
host os: Linux 6.6.6, NixOS, 23.05 (Stoat), 23.05.5184.946310306972
version: nix-env (Nix) 2.13.6
channels(root): "home-manager-23.11.tar.gz, nixos-23.11, nixos-hardware, nixos-unstable"
```
2 top lines point to it being 23.05, other one to 23.11 or unstable, logs point to 23.11:
```
/nix/store/skzb00cq9vb43ryyr8dyzxlqmqmfy0ss-nixos-23.11/nixos/lib/modules.nix:823:137:
```

Also you mentioned `It looks like the issue is in nixos code.`, but also from your logs:
```
       … while evaluating the option `systemd.services.trustix.serviceConfig':
...
       … while evaluating definitions from `/home/davidak/code/trustix/packages/trustix/nixos':
...

       … while evaluating derivation 'trustix-dev'
         whose name attribute is located at /nix/store/skzb00cq9vb43ryyr8dyzxlqmqmfy0ss-nixos-23.11/nixos/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'trustix-dev'
```
From the name I assume it is:
https://github.com/nix-community/trustix
So maybe try to disable everything related to `trustix` in your configuration.
And if error on rebuild disappears and you did not do something on top of it (like running old version) - it's better to look for the issue on `trustix` side.
As far as I can see they have replaced `pkgconfig` with `pkg-config` in:
https://github.com/nix-community/trustix/pull/60
