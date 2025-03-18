From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: Iso images (because of squashfs)
Date: Tue, 18 Mar 2025 20:17:39 +0000
Message-ID: <390696.c2734612411@nixpkgs.nixlore.dev>
In-Reply-To: <390696@nixpkgs.nixlore.dev>
References: <390696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390696#issuecomment-2734612411
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the meaning of the difference. When you `unsquashfs -lln -full-precision` the `nixos.squashfs` and `xubuntu.squashfs` files, all of the files except for the `squashfs-root` directory differ in timestamp. The Xubuntu ones have `1970-01-01 01:00:00` while the NixOS ones have `1970-01-01 01:00:01`, one second later.

These timestamps come from the files in the Nix store themselves, I think this is unrelated to `squashfs`. Could you make a derivation that just runs `ls --recursive --full-time` on the `aws-c-common` store path? I expect the difference would also show up there.

The next question is then of course, why the second difference? I would start by checking what file system `/nix/store` is, is it the same in both cases?

I realized `/nix/store/1k1bnir265n7jpbmwinj8hiwygnwrw3s-aws-c-common-0.9.27` on a non-NixOS machine where `/nix/store` is a btrfs filesystem, and it has timestamps of `1970-01-01 01:00:01.000000000 +0100`, so also the one additional second.
