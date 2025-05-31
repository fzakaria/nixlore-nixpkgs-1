From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e2fsprogs: support mkfs.ext4 -d with libarchive
Date: Sat, 31 May 2025 10:16:51 +0000
Message-ID: <408333.c2924871715@nixpkgs.nixlore.dev>
In-Reply-To: <408333@nixpkgs.nixlore.dev>
References: <408333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408333#issuecomment-2924871715
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Submitted two patches to upstream: https://github.com/tytso/e2fsprogs/pull/230. We can drop them here when they get merged in later versions.

Originally I was doing hacky things (below) with `patchelf` so the `dlopen` will pick up `libarchive` in the `RPATH`, but in the end I decided to simply link it directly, instead of upstream's way using `dlopen`.

```nix
# Add libarchive to RPATH; also to DT_NEEDED to not have it shrunk later in patchelf hook.
# As long as "libarchive.so" exists in the RPATH, the RPATH will be kept.
postBuild =
  lib.optionalString (withLibarchive && !stdenv.isDarwin) ''
    patchelf ./misc/mke2fs \
      --add-rpath "${lib.makeLibraryPath [ libarchive' ]}" \
      --add-needed "libarchive.so"
  ''
  + lib.optionalString (withLibarchive && stdenv.isDarwin) ''
    install_name_tool ./misc/mke2fs \
      -add_rpath "${lib.makeLibraryPath [ libarchive' ]}"
  '';
```
