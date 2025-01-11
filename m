From: "MartinLoeper" <MartinLoeper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-slim: fix dynamically compiled docker-slim go binaries should be statically linked
Date: Sat, 11 Jan 2025 20:49:29 +0000
Message-ID: <373029.c2585403875@nixpkgs.nixlore.dev>
In-Reply-To: <373029@nixpkgs.nixlore.dev>
References: <373029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373029#issuecomment-2585403875
X-GitHub-Login: MartinLoeper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this PR:

```sh
file ./result/bin/slim-sensor
./result/bin/slim-sensor: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/ld-linux-x86-64.so.2, stripped
```

After this PR:

```sh
file ./result/bin/slim-sensor
./result/bin/slim-sensor: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, stripped
```

The other binary which is named `slim` is not modified. It is also not copied into non-nix environments and thus must not be statically compiled.
