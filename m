From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/ec2-metadata-fetcher: decompress EC2 user data if compressed
Date: Tue, 24 Mar 2026 21:20:07 +0000
Message-ID: <290346.c4121442280@nixpkgs.nixlore.dev>
In-Reply-To: <290346@nixpkgs.nixlore.dev>
References: <290346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290346#issuecomment-4121442280
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @johnnywalker, thanks for this contribution! The core idea of decompressing user data at the fetch layer so all downstream consumers benefit transparently is exactly right. I decided to go a little further.

I've rebased your branch onto current master and pushed a few additional commits on top. Here's what changed:

1. I hardened the `try_decompress` function a bit. It now declares `ftype` as local, has an early return for empty files, and cleans up the temp file if decompression fails. 
2. Then I refactored it to use a `decompress_cmd` variable, which made it easy to extend: on top of your original `gzip` support, I've added `bzip2`, `xz`, `zstd`, and `lzip` decompression as well, following the set of "normal" compression algorithms in the nixpkgs codebase.
3. Each format has its own commit and a corresponding NixOS test in ec2-image.nix that exercises the full fetch-ec2-metadata pipeline with compressed user data.

I also tested the gzip path end-to-end on a real EC2 instance by building a custom AMI from this branch, launching it in us-west-2 with gzip-compressed user data, and verifying that the decompressed script executed correctly via amazon-init. All looked good.

Baring any objections, I'm going to merge this PR.
