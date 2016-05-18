From: "rrnewton" <rrnewton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Any way for LD_LIBRARY_PATH to *not* break nix-env's absolute paths for dynamic libs
Date: Wed, 18 May 2016 03:31:05 +0000
Message-ID: <327854.c2232712683@nixpkgs.nixlore.dev>
In-Reply-To: <327854@nixpkgs.nixlore.dev>
References: <327854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327854#issuecomment-2232712683
X-GitHub-Login: rrnewton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so it sounds like it's a known problem that LD_LIBRARY_PATH can break executables in /nix/store.

I spent some time reading about rpath, but I wasn't having luck controlling rpath or the loader directly from my own nix build (where I'm going through `gcc-wrapper`).

If we're always running a custom load, what the heck does it mean that `ld-linux-x86-64.so` claims to point to an Ubuntu system version under `/lib64`?  E.g.:

```
    /nix/store/phffgv3pwihmpdyk8xsz3wv8ydysch8w-glibc-2.23/lib/ld-linux-x86-64.so.2 => /lib64/ld-linux-x86-64.so.2 (0x00007f0bb1909000)
```
