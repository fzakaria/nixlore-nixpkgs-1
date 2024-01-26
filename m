From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: 3.6.0 -> 3.8.0
Date: Fri, 26 Jan 2024 16:27:50 +0000
Message-ID: <282286.c1912340010@nixpkgs.nixlore.dev>
In-Reply-To: <282286@nixpkgs.nixlore.dev>
References: <282286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282286#issuecomment-1912340010
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't setup a nix environment at the moment so I'll try to describe the build steps if it helps at all, otherwise do what you believe it's best!
>
Thank you for your help, GeopJr! It's 100% a nix problem. This is not feedback about your update, but simply a report on the work done.

>From my understanding based on your last comment, the problem is here, lib/blake3/ is read-only. Not sure why that is as I'm sure other shards in other crystal programs might also need to modify their files with macros but 🤷
>
I think it's all `crystal2nix` fault. It installs collision dependencies in /nix/store and creates symlinks to these folders. This means that during the build phase we do not have permissions to change dependencies folders. Macros and `post_build` in `shards` will not work.

>Some other stuff might worth looking into:
crystal/build-package.nix includes some additional options, not sure if it's possible to make it run crystal run blake3/src/compile_blake3.cr (or whatever its path is there) so it builds blake3c in advance
If in the future you find a better way to provide libblake3.a you can skip blake3.cr building it by setting BLAKE3_CR_DO_NOT_BUILD=1
>
The main problem is that I can build `blake3-cr` in other derivation, but when I run the `collision` build, it can’t build `blake3c`. I think that nix set some cflags/ldflags/etc, which prevent successful compilation and `libblake3.a` does not appear.
I set up a test environment on ubuntu and it worked, you did a good job, the problem is not related to the package itself.
