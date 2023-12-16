From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?=E2=80=9Cnix-env_--upgrade=E2=80=9D_says_=E2=80=9CUnsupported_N?= =?utf-8?q?ix_system:_aarch64-darwin=E2=80=9D?=
Date: Sat, 16 Dec 2023 20:59:11 +0000
Message-ID: <274817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274817
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I run

    nix-env --upgrade --dry-run

I get the following output:

```console
$ nix-env --upgrade --dry-run    
(dry run; not doing anything)
error:
       … while trying to find an upgrade for 'direnv-2.33.0'

       … in the right operand of the update (//) operator

         at /nix/store/8nklilzxgxvahmbcrimkpr72gldg10la-nixpkgs/nixpkgs/pkgs/stdenv/generic/check-meta.nix:479:5:

          478|     }
          479|     // attrs.meta or { }
             |     ^
          480|     # Fill `meta.position` to identify the source location of the package.

       … in the left operand of the update (//) operator

         at /nix/store/8nklilzxgxvahmbcrimkpr72gldg10la-nixpkgs/nixpkgs/pkgs/stdenv/generic/check-meta.nix:481:5:

          480|     # Fill `meta.position` to identify the source location of the package.
          481|     // optionalAttrs (pos != null) {
             |     ^
          482|       position = pos.file + ":" + toString pos.line;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Unsupported Nix system: aarch64-darwin
```

Metadata:

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - channels(bdesham): `"nixpkgs"`
 - channels(root): `"nixpkgs-22.05pre348320.cc68710784f"`
 - nixpkgs: `/Users/bdesham/.nix-defexpr/channels/nixpkgs`
```

I tried to roll back to an environment with an earlier version of Nix, but I got essentially the same result:

```console
$ nix-env --upgrade --dry-run
(dry run; not doing anything)
error:
       … while trying to find an upgrade for 'sqlite-3.43.2'

       … in the right operand of the update (//) operator

         at /nix/store/8nklilzxgxvahmbcrimkpr72gldg10la-nixpkgs/nixpkgs/pkgs/stdenv/generic/check-meta.nix:479:5:

          478|     }
          479|     // attrs.meta or { }
             |     ^
          480|     # Fill `meta.position` to identify the source location of the package.

       … in the left operand of the update (//) operator

         at /nix/store/8nklilzxgxvahmbcrimkpr72gldg10la-nixpkgs/nixpkgs/pkgs/stdenv/generic/check-meta.nix:481:5:

          480|     # Fill `meta.position` to identify the source location of the package.
          481|     // optionalAttrs (pos != null) {
             |     ^
          482|       position = pos.file + ":" + toString pos.line;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Unsupported Nix system: aarch64-darwin
```

The metadata for that environment was:

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(bdesham): `"nixpkgs"`
 - channels(root): `"nixpkgs-22.05pre348320.cc68710784f"`
 - nixpkgs: `/Users/bdesham/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274817
