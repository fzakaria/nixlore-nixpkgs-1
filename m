From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Fri, 04 Oct 2024 14:17:42 +0000
Message-ID: <344665.c2393823640@nixpkgs.nixlore.dev>
In-Reply-To: <344665@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#issuecomment-2393823640
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this PR, we did not explicitly set LD when invoking `make config` from `generate-config.pl`. In this case, LD defaults to `ld`. And `ld` is:

```
/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/ld
GNU ld (GNU Binutils) 2.42
```

This comes from from `pkgsLLVM.buildPackages.stdenv.cc`.
