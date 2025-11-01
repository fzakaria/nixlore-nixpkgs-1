From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 0-unstable-2025-01-28
Date: Sat, 01 Nov 2025 23:29:49 +0000
Message-ID: <377643.c3476958580@nixpkgs.nixlore.dev>
In-Reply-To: <377643@nixpkgs.nixlore.dev>
References: <377643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377643#issuecomment-3476958580
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LMMS build is broken in nixpkgs-unstable.
>
> ```
> CMake Error at CMakeLists.txt:1 (CMAKE_MINIMUM_REQUIRED):
>   Compatibility with CMake < 3.5 has been removed from CMake.
> 
>   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
>   to tell CMake that the project requires at least <min> but has been updated
>   to work with policies introduced by <max> or earlier.
> 
>   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
> ```
>
> There is a bug report upstream: [LMMS/lmms#7822](https://github.com/LMMS/lmms/issues/7822) and a reference to a PR on upstream's upstream... [lukas-w/qt5-x11embed#7](https://github.com/lukas-w/qt5-x11embed/pull/7)
>
> I believe we should patch the nix derivation to apply a cmake minimum version, until lmms solves that bug themselves.

I have tried this approach, however it still doesn't build. See https://github.com/NixOS/nixpkgs/pull/449868

I tried this pr's changes. With lmms updated to recent git commits, it builds. https://github.com/mio-19/nurpkgs/tree/main/pkgs/lmms
