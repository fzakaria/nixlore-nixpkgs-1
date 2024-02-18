From: "PigeonF" <PigeonF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `dockerTools.buildImageWithNixDb` does not produce reproducible images
Date: Sun, 18 Feb 2024 19:16:30 +0000
Message-ID: <289813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289813
X-GitHub-Login: PigeonF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using `dockerTools.buildImageWithNixDb` with different stores, the produced image is not reproducible, because the generated `/nix/var/nix/db/db.sqlite` contains timestamps.

### Steps To Reproduce

Given the following `flake.nix`
```nix
{
  outputs =
    { nixpkgs, ... }:
    let
      dockerTools = nixpkgs.legacyPackages.x86_64-linux.dockerTools;
    in
    {
      image = dockerTools.buildImageWithNixDb {
        name = "foo";
        copyToRoot = [ dockerTools.binSh ];
      };
    };
}
```
run the following steps
```console
$ nix build ".#image" --store /tmp/first
$ sha256sum /tmp/first/"$(readlink -f result)"
b64fedfaada9436648468328bebf0e0df921922844e3969292f0c545a7947005  /tmp/first//nix/store/3ngf7kjqhf332ky5isys423rq8a6ykd6-docker-image-foo.tar.gz
$ nix build ".#image" --store /tmp/second
$ sha256sum /tmp/second/"$(readlink -f result)"
9e1c1cc28b4df658ea1487d939680803c8b2b8d218c3d21c5f0549bd1876d733  /tmp/second//nix/store/3ngf7kjqhf332ky5isys423rq8a6ykd6-docker-image-foo.tar.gz
```
### Expected behavior

The produced image should be bit-by-bit identical.

### Additional context

The issue is that https://github.com/NixOS/nixpkgs/blob/9511a7b219df1f8d8f5c2a58c4870fde169fe397/pkgs/build-support/docker/default.nix#L64 will load different timestamps for different nix stores (the situtation of having different nix stores is relevant when building within ephemeral docker containers for example). I think the code responsible for the differing timestamps is <https://github.com/NixOS/nix/blob/60936f28e51bad1cf0a038ebfa24ce9bb97845a9/src/libstore/local-store.cc#L678>

I don't know if the proper fix is to adjust `nix` to allow reading from `SOURCE_DATE_EPOCH` or something similar in this case, or to change `dockerTools.buildImageWithNixDb` to reset the timestamps instead.

The following workaround makes the image reproducible for me (which could be upstreamed into `dockerTools.buildImageWithNixDb`)
```nix
{
  outputs =
    { nixpkgs, ... }:
    let
      dockerTools = nixpkgs.legacyPackages.x86_64-linux.dockerTools;
      buildPackages = nixpkgs.legacyPackages.x86_64-linux.buildPackages;
    in
    {
      reproducibleImage = dockerTools.buildImageWithNixDb {
        name = "foo";
        copyToRoot = [ dockerTools.binSh ];
        extraCommands = ''
          ${buildPackages.sqlite}/bin/sqlite3 nix/var/nix/db/db.sqlite "UPDATE ValidPaths SET registrationTime = ''${SOURCE_DATE_EPOCH}"
        '';
      };
    };
}
```
gives
```console
$ nix build ".#reproducibleImage" --store /tmp/first
$ sha256sum /tmp/first/"$(readlink -f result)"
dd7b3db5ae2a3d68abbac0636f0ba30fb07ae030537c4093a8358632fdf848c0  /tmp/first//nix/store/idf3gbvzpblws9dgpza3rmpjmrz17hrw-docker-image-foo.tar.gz
$ nix build ".#reproducibleImage" --store /tmp/second
$ sha256sum /tmp/second/"$(readlink -f result)"
dd7b3db5ae2a3d68abbac0636f0ba30fb07ae030537c4093a8358632fdf848c0  /tmp/second//nix/store/idf3gbvzpblws9dgpza3rmpjmrz17hrw-docker-image-foo.tar.gz
```
### Notify maintainers

- @roberth

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 24.05 (Uakari), 24.05.20240214.f7e8132`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289813
