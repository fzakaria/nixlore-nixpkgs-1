From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libarchive
Date: Sun, 31 Mar 2024 17:53:50 +0000
Message-ID: <300512.c2028844432@nixpkgs.nixlore.dev>
In-Reply-To: <300512@nixpkgs.nixlore.dev>
References: <300512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300512#issuecomment-2028844432
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also did the mass rebuild with `lzma-5.4.6`, but `libarchive-3.7.2` passed it's checks:

```
ldd $(nix build .#libarchive --print-out-paths)/bin/bsdtar | grep lzma 
        liblzma.so.5 => /nix/store/bg3mbjl5rbifpv2n9fvbid8g5wjvqza7-xz-5.4.6/lib/liblzma.so.5 (0x00007f19a2729000)
```

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.151, NixOS, 24.05 (Uakari), 24.05.20240329.0f2f2a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/8lh19hz4myxak6763wqrskc9vdjz8h0l-source`
```

This would indicate to me that it is either kernel version or `x86_64` arch related.  

edit: the build machine is an Intel E5-2699v5.
