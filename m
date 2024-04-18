From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/binfmt: Add support for using statically-linked QEMU (continuation of #160802)
Date: Thu, 18 Apr 2024 14:04:22 +0000
Message-ID: <300070.c2063947193@nixpkgs.nixlore.dev>
In-Reply-To: <300070@nixpkgs.nixlore.dev>
References: <300070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300070#issuecomment-2063947193
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the interest of this not being left lying around for 2 years again, would it be possible to get the changes to `pkgs/` merged first and then get the options working? (If asked, I'll submit that as a PR, I'm just not sure having a third PR on the same topic would be nice.)

PS: I'm testing this right now, and I'm not actually sure its working right.
```nix
{lib, pkgs, ...}: {
  environment.etc."binfmt.d/nix-hack-qemu-user-statc.conf".text = let
    pr = pkgs.fetchFromGitHub {
      owner = "NixOS";
      repo = "nixpkgs";
      rev = "pull/300070/head"; #"d01bb6a1f7b820437406b4b341f77537c04bdc50";
      hash = "sha256-7uBcm17HVjPW5JBmEnyg+yVb1qDkiXHKfeLjR7wfyek=";
    };
    patched = import pr {system = "x86_64-linux";};
    # Workaround for https://github.com/NixOS/nixpkgs/issues/295608
    qus = patched.qemu-user-static.override {
      pkgsStatic =
        patched.pkgsStatic
        // {
          qemu = patched.pkgsStatic.qemu.override {
            texinfo = patched.pkgsStatic.texinfo.override {
              perl = pkgs.perl;
            };
            hostCpuTargets = ["aarch64-linux-user"];
          };
        };
    };
  in
    lib.concatStringsSep ":" [
      ""
      "aarch64-linux"
      "M"
      ""
      "\\x7fELF\\x02\\x01\\x01\\x00\\x00\\x00\\x00\\x00\\x00\\x00\\x00\\x00\\x02\\x00\\xb7\\x00"
      "\\xff\\xff\\xff\\xff\\xff\\xff\\xff\\x00\\xff\\xff\\xff\\xff\\xff\\xff\\x00\\xff\\xfe\\xff\\xff\\xff"
      "${qus}/bin/qemu-aarch64"
      "FOCP"
    ];
}
```
and running
```bash
docker run --rm -ti --platform linux/arm64 ubuntu:jammy bash -c 'apt-get update && apt-get -y install dnsutils'
```
yields me
```
…
Setting up dnsutils (1:9.18.18-0ubuntu0.22.04.2) ...
Processing triggers for libc-bin (2.35-0ubuntu3.6) ...
Segmentation fault (core dumped)
Segmentation fault (core dumped)
dpkg: error processing package libc-bin (--configure):
 installed libc-bin package post-installation script subprocess returned error exit status 139
Errors were encountered while processing:
 libc-bin
E: Sub-process /usr/bin/dpkg returned an error code (1)
```
