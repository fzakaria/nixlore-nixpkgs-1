From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Thu, 04 Jul 2024 21:40:30 +0000
Message-ID: <307880.rc1666075600@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1664910748@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1664910748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1666075600
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/0002-Avoid-UB-when-std-vector-is-empty.patch b/pkgs/by-name/ld/ld64/0002-Avoid-UB-when-std-vector-is-empty.patch
> @@ -0,0 +1,1239 @@
> +From e4434c35b2922bbcf1034ccfc985c33cf6afc90b Mon Sep 17 00:00:00 2001

I dropped the UB patch and stopped building ld64 with LTO (except as an install check).

> so this looks like it is when ld64 is built in the preConfigure when it is using a debug build and asserts are enabled and thus failing on an assert -- which isn't what i was asking about.

You asked about the crash, and that was the crash I was experiencing. The other crash happens when linking other things, but it’s not reproducible. Usually when it crashes, rerunning the build will successfully link.

This is one of the crash logs, but they vary: https://gist.github.com/reckenrode/a72a5b0f1376490465e5cf3ac5495776.

> but __n is zero and empty, but the calling code just checking if the vector is empty anyway, as &vector[0] != &vector[0] will fail and thus will not try to process any data in the vector.

`&vector[0]` is supposed to be UB, and clang will warn about comparing the result, but it only does so when I compare it to a `nullptr` or use it in a conditional. If I compare `&vector[0] != &vector[0]`, it doesn’t. It also doesn’t if I hide the access in a method (like Apple does in ld64).

Anyway, as mentioned above, I dropped the UB patch and LTO.  Let’s see if that helps.
