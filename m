From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Thu, 04 Jul 2024 09:26:30 +0000
Message-ID: <307880.rc1665420843@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1664910748@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1664910748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1665420843
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/0002-Avoid-UB-when-std-vector-is-empty.patch b/pkgs/by-name/ld/ld64/0002-Avoid-UB-when-std-vector-is-empty.patch
> @@ -0,0 +1,1239 @@
> +From e4434c35b2922bbcf1034ccfc985c33cf6afc90b Mon Sep 17 00:00:00 2001

> aarch64-darwin. This crash happened every time. I didn’t check x86_64-darwin. The crashes that happen there don’t happen reliably (i.e., you can retry the build, and it succeeds).
>
> https://gist.github.com/reckenrode/33d69a3e0fb3b42610603b9c6c544c2c

so this looks like it is when ld64 is built in the preConfigure when it is using a debug build and asserts are enabled and thus failing on an assert -- which isn't what i was asking about. i think i hit the same thing on x64 when a `_LIBCPP_ASSERT` fires in a debug build tho the assert seems unnecessary.
```
 include/c++/v1/vector:1459: assertion __n < size() failed: vector[] index out of bounds[2]
```
but __n is zero and empty, but the calling code just checking if the vector is empty anyway, as `&vector[0] != &vector[0]` will fail and thus will not try to process any data in the vector.

i disabled the assertions and successfully built up to `nix-build -A git -A SDL -A SDL2` without the UB patch. I am trying to build again with the UB patch enabled to see if it fails or not.

[edit] both with and without the patch have succeeded for me on x64 darwin. 16 cores, 64 gb ram. jobs set to 2. will run again.
