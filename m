From: "jwakely" <jwakely@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: broaden `useCcForLibs` condition
Date: Mon, 16 Sep 2024 14:15:01 +0000
Message-ID: <341715.c2353051852@nixpkgs.nixlore.dev>
In-Reply-To: <341715@nixpkgs.nixlore.dev>
References: <341715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341715#issuecomment-2353051852
X-GitHub-Login: jwakely
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The best supported states are: a. `old-gcc` / `old-libstdc++-headers` / `old-libstdc++.so` b. `old-gcc` / `old-libstdc++-headers` / `new-libstdc++.so` c. `new-gcc` / `new-libstdc++-headers` / `new-libstdc++.so`

Yes.

> AFAIU with this change `nixpkgs` will get the following mixes time to time:
>
>     1. `old-gcc`, `new-libstdc++-headers`, `new-libstdc++.so`: ok-ish, best effort(?) but might break on parsing of unguarded new features in headers added for new `gcc`.

For the latest releases, in theory, there should be no unguarded features. Use of new built-ins should always be guarded by a `__has_builtin` check or similar. Because otherwise it might not work with Clang. But no guarantees. It's not supported to mix headers from one GCC release with the `g++` from another GCC release.

>     2. `new-gcc`, `old-libstdc++-headers`, `old-libstdc++.so`: bad, breaks when new `gcc` expects fresh `c++` symbols out of `libstdc++.so`.

Probably won't work. Likely to fail at link time. Might fail at compile time (e.g. if GCC adds a new built-in like `__is_function` which uses a name that was previously used for a normal identifier, like a class template in `<type_traits>`. The old header might not compile, because the name of the class template is now treated as a reserved compiler built-in.

>
>
> @jwakely, does `a/b/c` and `1/2` sound about right WRT `gcc` support and `libstdc++` version mismatch?

Yeah. Technically, no mismatch is supported **at all**. You're on your own if you do this.
