From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Sat, 27 Jul 2024 03:17:53 +0000
Message-ID: <318226.rc1693744252@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689000052@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689000052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1693744252
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

tl;dr of the tl;dr. option 1 breaks building `elastix`. no idea.

tl;dr -- ranking of methods
1. https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1692828567 modify `addCMakeParams` and use various CMAKE_XXX permutations. up sides -- strictDeps works better, meson still works. downside, avoids binaries in `bin` but can still pick up binaries that may exist in `share`, `lib` or `include`. However, this is an improvement over where we are today without adding further regressions.
2. patch cmake and use `NIXPKGS_CMAKE_PREFIX_PATH`. this is like `CMAKE_PREFIX_PATH` but doesn't search for binaries. fixes strictDeps, binaries are searched via PATH, however, meson breaks when using cmake to locate packages thus requiring a patch.
3. use CMAKE_FIND_ROOT_PATH. fixes strictDeps. out-of-sandbox builds pick up binaries from /bin, meson still broken. would need to patch cmake so doesn't seem better than option 2.

so i think should go with option 1. and open an issue and perhaps try to transition to a full solution. I just don't have the bandwidth to be searching / testing other solutions. even option 1 needs to run more tests as i did most of my tests using a patched cmake. there are 3600 cmake builds that are overridable without strict deps set, so need to do like 600 builds at least. could re-run all the strict dep builds as well and just skip the 30 or so already patched. anyway, this is just more time than i have available.

yeah, `CMAKE_FIND_ROOT_PATH` almost works except for falling back to search in `/{bin,include,lib,etc}` for programs before searching the PATH which is the same issue we have with just using `CMAKE_PREFIX_PATH`. I verified doing a nix-shell build on ubuntu picks up the system compiler rather than the nix one. On darwin `/bin` is not linked to `/usr/bin` so there is less there, at least in my monterey VM but that still seems like a problem esp because darwin sandbox isn't enabled by default.

frustrating -- that seemed so promising.

> We could basically implement the logic that
> 
>     * `CMAKE_PREFIX_PATH_BUILD` and `CMAKE_PREFIX_PATH` are added to `find_program`'s `paths`

so this basically would just amount to `export CMAKE_PREFIX_PATH_BUILD=$PATH` (or i guess the paths stripped of the leaf directory). Given that it would require patching cmake I don't see the advantage over the current patching strategy -- ignoring prefix-path for `find_program`.  

>     * `CMAKE_PREFIX_PATH_HOST` and `CMAKE_PREFIX_PATH` are added to `find_library`'s and `find_path`'s `paths` (a big stretch, assuming that `find_path` is used to lookup host's stuff)

i think this is how `NIXPKGS_CMAKE_PREFIX_PATH` works in the current cmake patch. renaming seems fine I just tried to avoid `CMAKE` prefix to avoid a future collision.
