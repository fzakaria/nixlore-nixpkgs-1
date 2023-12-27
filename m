From: "onetom" <onetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=E2=80=9Cnix-env_--upgrade=E2=80=9D_says_=E2=80=9CUnsupport?= =?utf-8?q?ed_Nix_system:_aarch64-darwin=E2=80=9D?=
Date: Wed, 27 Dec 2023 04:33:20 +0000
Message-ID: <274817.c1869938805@nixpkgs.nixlore.dev>
In-Reply-To: <274817@nixpkgs.nixlore.dev>
References: <274817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274817#issuecomment-1869938805
X-GitHub-Login: onetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here, but it breaks on the `nss-cacert` package, after successfully running `sudo -i nix-channel --update`:

```
❯ sudo -i nix-channel --list  
nixpkgs https://nixos.org/channels/nixpkgs-unstable

❯ sudo -i nix-env -u  
error:
       … while trying to find an upgrade for 'nss-cacert-3.92'

       … in the right operand of the update (//) operator

         at /nix/store/j8sh7dkdp9lrlw6qhyj415zzy8vg2ds2-nixpkgs/nixpkgs/pkgs/stdenv/generic/check-meta.nix:479:5:

          478|     }
          479|     // attrs.meta or { }
             |     ^
          480|     # Fill `meta.position` to identify the source location of the package.

       … in the left operand of the update (//) operator

         at /nix/store/j8sh7dkdp9lrlw6qhyj415zzy8vg2ds2-nixpkgs/nixpkgs/pkgs/stdenv/generic/check-meta.nix:481:5:

          480|     # Fill `meta.position` to identify the source location of the package.
          481|     // optionalAttrs (pos != null) {
             |     ^
          482|       position = pos.file + ":" + toString pos.line;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Unsupported Nix system: aarch64-darwin
```

As recommended above, explicitly asking for the individual packages to upgrade did work:
```
❯ sudo -i nix-env --upgrade nss-cacert  
upgrading 'nss-cacert-3.92' to 'nss-cacert-3.95'
these 2 paths will be fetched (0.32 MiB download, 0.93 MiB unpacked):
  /nix/store/f7nd6i5yzspkrhmqilmzf886mxw7h4gr-nss-cacert-3.95-p11kit
  /nix/store/4f7kdya0mnkabmpa03lb007bwcw2c8p6-nss-cacert-3.95-unbundled
copying path '/nix/store/f7nd6i5yzspkrhmqilmzf886mxw7h4gr-nss-cacert-3.95-p11kit' from 'https://cache.nixos.org'...
copying path '/nix/store/4f7kdya0mnkabmpa03lb007bwcw2c8p6-nss-cacert-3.95-unbundled' from 'https://cache.nixos.org'...
building '/nix/store/4akp26vp3gnkysfwvgfdifx2m72pkms8-user-environment.drv'...

❯ sudo -i nix-env --upgrade nix
...
copying path '/nix/store/h3h900clwa2sri36pi4fwhzy2pq8p3iw-nix-2.19.2' from 'https://cache.nixos.org'...
copying path '/nix/store/hymkh0h91khxr6x8h2zgk28vhd63jr2q-nix-2.19.2-dev' from 'https://cache.nixos.org'...
building '/nix/store/h8lhvml2ns2yvwcgxrdc4gzfg6yfj05h-user-environment.drv'...
```

but upgrade on its own still fails with the same errors, even after these manual upgrades:
```
❯ sudo -i nix-env -u           
error:
       … while trying to find an upgrade for 'nss-cacert-3.95'
...
```


`nix-shell -p nix-info --run "nix-info -m"`:
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```
