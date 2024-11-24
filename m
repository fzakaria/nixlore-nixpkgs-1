From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix build for non x86_64 hostPlatforms
Date: Sun, 24 Nov 2024 10:15:13 +0000
Message-ID: <358590.rc1855414169@nixpkgs.nixlore.dev>
In-Reply-To: <358590.rc1855335885@nixpkgs.nixlore.dev>
References: <358590@nixpkgs.nixlore.dev> <358590.rc1855335885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358590#discussion_r1855414169
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -64,6 +64,7 @@ let
>      "link=${link}"
>      "-sEXPAT_INCLUDE=${expat.dev}/include"
>      "-sEXPAT_LIBPATH=${expat.out}/lib"
> +    "define=BOOST_STACKTRACE_LIBCXX_RUNTIME_MAY_CAUSE_MEMORY_LEAK"

It builds the `noop`, `basic`, and `addr2line` variants of `stacktrace`. Perhaps the fact that it’s skipping `backtrace` on `aarch64-linux` shields us?

```
…
    - libbacktrace builds      : no [2]
    - cxx11_rvalue_references  : yes [3]
    - libbacktrace builds      : no [3]
    - addr2line builds         : yes [2]
    - WinDbg builds            : no [2]
    - WinDbg builds            : no [3]
    - WinDbgCached builds      : no [2]
    - WinDbgCached builds      : no [3]
    - BOOST_COMP_GNUC >= 4.3.0 : no [2]
    - BOOST_COMP_GNUC >= 4.3.0 : no [4]
    - cxx11_hdr_thread         : yes [2]
    - cxx11_hdr_regex          : yes [2]

[1] gcc-14
[2] gcc-14/release/arm_64/threading-multi/visibility-hidden
[3] gcc-14/release/arm_64/build-no/threading-multi/visibility-hidden
[4] gcc-14/release/arm_64/link-static/threading-multi/visibility-hidden
```
