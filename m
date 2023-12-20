From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: electron from-source headers are in the wrong format
Date: Wed, 20 Dec 2023 11:53:05 +0000
Message-ID: <275627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275627
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
$ nix build nixpkgs#electron_26-bin.headers
$ file $(readlink ./result)
/nix/store/vnp5jnvpw0q6afc9pfkynwb72i1yszcp-node-v26.3.0-headers.tar.gz: gzip compressed data, was "node_headers.tar", last modified: Wed Oct  4 20:06:25 2023, max compression, original size modulo 2^32 1392640

$ nix build nixpkgs#electron_26.headers
$ file $(readlink ./result)
/nix/store/3m4ylx9m7bk2ci5cymv8z2q3y4hf677l-node-v18.16.1-headers.tar.xz: XZ compressed data, checksum CRC64
```
Believe it or not, node-gyp can't unpack XZ :(

> Error: TAR_BAD_ARCHIVE: Unrecognized archive format

### Additional context
Add any other context about the problem here.

### Notify maintainers
@yu-re-ka

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(yorick): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/iarm76b9p60gbkxs0n3dww1r2f4gs650-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275627
