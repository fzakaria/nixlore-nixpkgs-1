From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 4.4 -> 4.5
Date: Thu, 12 Jun 2025 00:58:16 +0000
Message-ID: <415996.c2964668472@nixpkgs.nixlore.dev>
In-Reply-To: <415996@nixpkgs.nixlore.dev>
References: <415996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415996#issuecomment-2964668472
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @silvanshade Blender seems to require 2021.13.0 now, I tried overriding all the deps, but maybe I missed some. Compiling everything takes 20mins, so It's a bit of a headache, and I can't seem to grok the coredump. Thanks for your input tho.
> 
> https://gist.github.com/YellowOnion/32051338b1a553c5ae51a0c667b14145

A lot of that output looks thread related but it's hard to tell if that means anything here. But looking through the CMake files, it does seem like it should be possible to change which version is used.

I would try modifying the related variables in `versions.cmake`:

https://github.com/blender/blender/blob/da82ed18f19507ff39a3c2f40f633a723af75af4/build_files/build_environment/cmake/versions.cmake#L367-L377

And the call to `find_package_wrapper` in `platform_unix.cmake`:

https://github.com/blender/blender/blob/da82ed18f19507ff39a3c2f40f633a723af75af4/build_files/cmake/platform/platform_unix.cmake#L547-L554

You could also try setting up [ccache](https://nixos.wiki/wiki/CCache) to help with build times while investigating.

EDIT: Also maybe try building with TBB completely disabled by setting `WITH_TBB=OFF` in the CMake variables? I guess that will disable some features but might get you far enough to see if that was the problem or not.
