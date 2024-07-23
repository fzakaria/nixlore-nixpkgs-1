From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: step-cli
Date: Tue, 23 Jul 2024 09:32:49 +0000
Message-ID: <329329.c2244719842@nixpkgs.nixlore.dev>
In-Reply-To: <329329@nixpkgs.nixlore.dev>
References: <329329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329329#issuecomment-2244719842
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems to have built fine for me on latest, being [996ec7c](https://github.com/NixOS/nixpkgs/commit/996ec7cce165075f1c1e6d9550630264a5773deb). `nix build -L github:nixos/nixpkgs/996ec7cce165075f1c1e6d9550630264a5773deb#step-cli`

To check you probably need to add `--rebuild`, ie:
`nix build -L github:nixos/nixpkgs/996ec7cce165075f1c1e6d9550630264a5773deb#step-cli --rebuild`

```text
nix build -L github:nixos/nixpkgs/996ec7cce165075f1c1e6d9550630264a5773deb#step-cli --rebuild
source> sourcing setup hook '/nix/store/yq6n8b0mnk0qxzbs3ajsjcp8ziwqylrl-patchelf-0.15.0/nix-support/setup-hook'
source> sourcing setup hook '/nix/store/iks1pihvbilsh5sy8qvpd638k422w9i8-update-autotools-gnu-config-scripts-hook/nix-support/setup-hook'
source> sourcing setup hook '/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh'
source> sourcing setup hook '/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh'
source> sourcing setup hook '/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh'
source> sourcing setup hook '/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh'
source> sourcing setup hook '/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh'
source> sourcing setup hook '/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh'
source> sourcing setup hook '/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh'
source> sourcing setup hook '/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh'
source> sourcing setup hook '/nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh'
source> sourcing setup hook '/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh'
source> sourcing setup hook '/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh'
source> sourcing setup hook '/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh'
source> sourcing setup hook '/nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh'
source> trying https://github.com/smallstep/cli/archive/refs/tags/v0.27.2.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> 100 1603k    0 1603k    0     0  1096k      0 --:--:--  0:00:01 --:--:-- 2045k
source> evaling implicit 'postFetch' string hook
source> unpacking source archive /build/v0.27.2.tar.gz
source> calling 'unpackCmd' function hook '_defaultUnpack' /build/v0.27.2.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/w00x7fj5zmcmvpa8zcg4wrwcr2a9abh6-source.drv':
         specified: sha256-lM42KlTgOch6AwQIzvjQNH1wVfFikVI9rVgH2/2KyJE=
            got:    sha256-9w7rUtlLa1kl9oVboWZWj4eoZh+pPdGsEEQDWYdEMns=
error: 1 dependencies of derivation '/nix/store/bbir65jdlw1xklrgzyc0jriynz2my07b-step-cli-0.27.2-go-modules.drv' failed to build
error: 2 dependencies of derivation '/nix/store/dlph1gwfz8ilwwmw3z4gmx06kfz0ay1r-step-cli-0.27.2.drv' failed to build
```
