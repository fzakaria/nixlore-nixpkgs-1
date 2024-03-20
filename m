From: "bltavares" <bltavares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emulated cross-architecture build leaves a broken rust-std derivation on NixOS
Date: Wed, 20 Mar 2024 18:27:03 +0000
Message-ID: <297340.c2010318759@nixpkgs.nixlore.dev>
In-Reply-To: <297340@nixpkgs.nixlore.dev>
References: <297340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297340#issuecomment-2010318759
X-GitHub-Login: bltavares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comparing the emulation `binfmt_misc` registration between a working host and NixOS, it seems there are a few missing flags.


**Debian host**
```
$ cat /proc/sys/fs/binfmt_misc/qemu-aarch64
enabled
interpreter /usr/libexec/qemu-binfmt/aarch64-binfmt-P
flags: POCF
offset 0
magic 7f454c460201010000000000000000000200b700
mask ffffffffffffff00fffffffffffffffffeffffff
```

**NixOS host**
```sh
$ cat /proc/sys/fs/binfmt_misc/aarch64-linux
enabled
interpreter /run/binfmt/aarch64-linux
flags: P
offset 0
magic 7f454c460201010000000000000000000200b700
mask ffffffffffffff00ffffffffffff00fffeffffff
```

It seems that these [flags are possible to be set](https://github.com/NixOS/nixpkgs/blob/d30ff65b24780acb2323b1873801a77bd4151239/nixos/modules/system/boot/binfmt.nix#L15-L20) on NixOS, but they are [disabled by default](https://github.com/NixOS/nixpkgs/blob/d30ff65b24780acb2323b1873801a77bd4151239/nixos/modules/system/boot/binfmt.nix#L221).

To match exactly the same configuration as the Debian host, I've applied the following overrides:

```nix
{
  boot.binfmt.emulatedSystems = ["aarch64-linux"];
  boot.binfmt.registrations.aarch64-linux = {
    matchCredentials = true;
    fixBinary = true;
    mask = lib.mkForce ''\xff\xff\xff\xff\xff\xff\xff\x00\xff\xff\xff\xff\xff\xff\xff\xff\xfe\xff\xff\xff'';
  };
}

```

This results in the same configuration options as the compared host:

```sh
$ cat /proc/sys/fs/binfmt_misc/aarch64-linux

enabled
interpreter /run/binfmt/aarch64-linux
flags: POCF
offset 0
magic 7f454c460201010000000000000000000200b700
mask ffffffffffffff00fffffffffffffffffeffffff
```

The interpreter points to a `qemu-static-*-P` binary, just like the Debian host.

```sh 
$ file /run/binfmt/aarch64-linux
/run/binfmt/aarch64-linux: symbolic link to /nix/store/mp17zkcxaqmjyjbhb3pvr0ni2z8jgnzh-qemu-aarch64-binfmt-P-x86_64-unknown-linux-musl/bin/qemu-aarch64-binfmt-P
```

I've attempted a few combinations of parameters, such as `wrapInterpreterInShell` and `preserveArgvZero` without much success yet.
