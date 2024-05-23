From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchCargoTarball` fails with MITM proxy
Date: Thu, 23 May 2024 17:03:03 +0000
Message-ID: <304483.c2127651884@nixpkgs.nixlore.dev>
In-Reply-To: <304483@nixpkgs.nixlore.dev>
References: <304483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304483#issuecomment-2127651884
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to be `CARGO_HTTP_CAINFO` being set to nixpkgs cacert. It probably should be set to honor nix's `ssl-cert-file` configuration option if possible

ran with `set -x` under a `nix develop` to pick out the env var.
```
$ nix develop /nix/store/flc8rvyw15ds0d8ypk6896xj5b86lxyb-package-vendor.tar.gz.drv
$ genericBuild
<SNIP>
Running phase: buildPhase
    Updating crates.io index
error: failed to sync
<SNIP>

$ export CARGO_HTTP_CAINFO=/nix/store/3yj2bifa5d0jkv68v4izdxl6kqcg9xzy-nss-cacert-3.98/etc/ssl/certs/ca-bundle.crt
$ cargo vendor package-vendor.tar.gz-env --respect-source-config
    Updating crates.io index
error: failed to sync
<SNIP>
$ export CARGO_HTTP_CAINFO=/etc/ssl/certs/ca-certificates.crt
$ cargo vendor package-vendor.tar.gz-env --respect-source-config    # succeeds
```
