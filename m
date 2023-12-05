From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xorriso (source tarball changed upstream)
Date: Tue, 05 Dec 2023 04:32:01 +0000
Message-ID: <272189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272189
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `nixpkgs#xorriso` without substituters.

### Build log

```
error: hash mismatch in fixed-output derivation '/nix/store/vcw500ywbrj1nr3p3p1z2w6wiy36scql-xorriso-1.5.7.tar.gz.drv':
         specified: sha256-hnV3w4f2tKmjIk60Qd7Y+xY432y8Bg+NGh5dAPMY9QI=
            got:    sha256-B7lV3n3e1aF7yJsLxwi8C8m3sBmUUePpCV9KfWRuTm0=
```

### Additional context

`xorriso-1.5.7.tar.gz` was replaced upstream: see [xorriso-1.5.7-changes.patch.gz](https://github.com/NixOS/nixpkgs/files/13555105/xorriso-1.5.7-changes.patch.gz). I had to `gzip` it because GH was refusing to accept the upload for some reason.

The [xorriso download page](https://www.gnu.org/software/xorriso/#download) calls 1.5.7 a "development snapshot", so I suppose from their perspective it's possible for it to change.

Current source archive hashes:
```
$ sha256sum /nix/store/z0bkv3q92is0ckj7iivdqi093y2v72fr-xorriso-1.5.7.tar.gz xorriso-1.5.7.tar.gz 
867577c387f6b4a9a3224eb441ded8fb1638df6cbc060f8d1a1e5d00f318f502  /nix/store/z0bkv3q92is0ckj7iivdqi093y2v72fr-xorriso-1.5.7.tar.gz
07b955de7dded5a17bc89b0bc708bc0bc9b7b0199451e3e9095f4a7d646e4e6d  xorriso-1.5.7.tar.gz
```
### Notify maintainers

@AndersonTorres

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.20231202.933d7dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(endgame): `""`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272189
