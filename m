From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Thu, 18 Jul 2024 22:40:40 +0000
Message-ID: <327653.c2237738602@nixpkgs.nixlore.dev>
In-Reply-To: <327653@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#issuecomment-2237738602
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some basic testing with armv6. My hacky flake:

```nix
{
  inputs = {
    nixpkgs.url = "github:tie/nixpkgs/dc174b5cb8be64c168ad29bde661d23058501161";
  };

  outputs = { self, nixpkgs }: {
    packages.armv6l-linux = import nixpkgs {
      localSystem = {
        system = "x86_64-linux";
      };
      crossSystem = nixpkgs.lib.systems.examples.raspberryPi // {
        gcc = {
          arch = "armv6kz";
          fpu = "vfpv2";
        };
      };
    };

    packages.x86_64-linux = import nixpkgs {
      system = "x86_64-linux";
    };
  };
}
```
---

```
$ nix build --system armv6l-linux .#nodejs_20
$ file ./result/bin/node 
./result/bin/node: ELF 32-bit LSB executable, ARM, EABI5 version 1 (GNU/Linux), dynamically linked, interpreter /nix/store/lfv020g79z6xahbj7spn2gbdpa0q7mpy-glibc-armv6l-unknown-linux-gnueabihf-2.39-52/lib/ld-linux-armhf.so.3, for GNU/Linux 3.10.0, not stripped
$ ./result/bin/node -e "console.log(require('os').arch())"
arm
```

✅ Running node v20 using qemu looks good

---

```
$ nix build --system armv6l-linux .#nodejs_22
$ file ./result/bin/node 
result/bin/node: ELF 32-bit LSB executable, ARM, EABI5 version 1 (GNU/Linux), dynamically linked, interpreter /nix/store/lfv020g79z6xahbj7spn2gbdpa0q7mpy-glibc-armv6l-unknown-linux-gnueabihf-2.39-52/lib/ld-linux-armhf.so.3, for GNU/Linux 3.10.0, not stripped
$ ./result/bin/node -e "console.log(require('os').arch())"
arm
```

✅ Running node v22 using qemu looks good

---

I'll try to run node on a RPi1 during the weekend.

But this looks really promising! Thank you a lot for tackling this problem :-)
