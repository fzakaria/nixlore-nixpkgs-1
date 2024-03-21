From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Mark ppc64 w/ ELFv2 as unsupported
Date: Thu, 21 Mar 2024 09:00:14 +0000
Message-ID: <295906.c2011678749@nixpkgs.nixlore.dev>
In-Reply-To: <295906@nixpkgs.nixlore.dev>
References: <295906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295906#issuecomment-2011678749
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Draft, because I still wanna try installing Adélie Linux on my hardware and give the valgrind there a test ([which is where this patch seems to originate from](https://git.adelielinux.org/adelie/packages/-/blob/14ff2b81cc8f03e97af4dab6b33953fc6752772e/user/valgrind/0001-Ensure-ELFv2-is-supported-on-PPC64.patch)). If it works there, then I'll try to dig deeper into this.

```
puna@HC ~> grep PRETTY_NAME /etc/os-release
PRETTY_NAME="Adélie Linux 1.0 (Beta 5)"
puna@HC ~> file ./test
./test: ELF 64-bit MSB pie executable, 64-bit PowerPC or cisco 7500, OpenPOWER ELF V2 ABI, version 1 (SYSV), dynamically linked, interpreter /lib/ld-musl-powerpc64.so.1, with debug_info, not stripped
puna@HC ~> valgrind -q ./test
Hello world!
puna@HC ~> echo $status
0
```

Dig deeper, we shall do…
