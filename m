From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mate.mate-(various): fix cross build
Date: Mon, 20 Jan 2025 22:19:21 +0000
Message-ID: <375316.c2603300583@nixpkgs.nixlore.dev>
In-Reply-To: <375316@nixpkgs.nixlore.dev>
References: <375316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375316#issuecomment-2603300583
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some of these are good, a few bring build tools into the runtime environment.

for example:
```sh
$ nix-build -A pkgsCross.aarch64-multiplatform.mate.mate-tweak
/nix/store/jwvj7kvlg3qj4mzzkrv05szq41lw5z4a-mate-tweak-22.10.0-aarch64-unknown-linux-gnu
$ grep -a "'PATH'" /nix/store/jwvj7kvlg3qj4mzzkrv05szq41lw5z4a-mate-tweak-22.10.0-aarch64-unknown-linux-gnu/bin/mate-tweak
    --prefix 'PATH' ':' '/nix/store/jwg1x8lkh39hkbikjf0m1rx0rdl6azj5-python3-aarch64-unknown-linux-gnu-3.12.8/bin:/nix/store/jwvj7kvlg3qj4mzzkrv05szq41lw5z4a-mate-tweak-22.10.0-aarch64-unknown-linux-gnu/bin:/nix/store/hv0z7qz5j0p8mjjfh3x82riskxzsb48v-python3.12-distro-1.9.0-aarch64-unknown-linux-gnu/bin:/nix/store/iwdv2jdpi16mm5ghii5sm0vh9ysj6bwk-gobject-introspection-wrapped-aarch64-unknown-linux-gnu-1.82.0-dev/bin:/nix/store/rx0d49hdqxh990wc4ski4pgpzp2lkd5y-glib-aarch64-unknown-linux-gnu-2.82.4-dev/bin:/nix/store/2n7lfxknz5x3z66q81nr0nd7aga9435g-gettext-aarch64-unknown-linux-gnu-0.22.5/bin:/nix/store/6smzf2lnfvdcnfcp925rsncx3c5rw242-glib-aarch64-unknown-linux-gnu-2.82.4-bin/bin' \
```

problem with the above line being:
```
/nix/store/rx0d49hdqxh990wc4ski4pgpzp2lkd5y-glib-aarch64-unknown-linux-gnu-2.82.4-dev/bin
```

`glib.dev` contains files for the build platform; we don't want that to be on PATH when we run the host `mate-tweaks` binary. not sure what does the wrapping here: probably some python build hook?
