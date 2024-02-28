From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Wed, 28 Feb 2024 13:35:35 +0000
Message-ID: <280501.c1968997857@nixpkgs.nixlore.dev>
In-Reply-To: <280501@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#issuecomment-1968997857
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added 2 more options, which should help us with covering possible situations:

- `tagFormat`: Filter tags to match a certain `grep -Eo` format. This should help with upstreams that provide pointless `latest` tags.
  - I don't have an immediate use for this inside of Nixpkgs, but I have seen upstreams that do this.
- `tagConverter`: Points to a command that should convert a prefix-stripped tag passed via stdin into our version format on stdout. This should provide better flexibility in handling tagging formats like `release_x_y_z`.
  - We have a single user of this, `chirp`.
  - `cegui` *would* also use this, if we weren't using a branch that lacks any tags. It's kind of pointlessly set there, as a "this is what we *would* do" kinda thing.

With that, the only packages that need to rely on `hardcodeZeroVersion` and their reasons are:

- `mpvScripts.mpv-webm`: Upstream only provides a constantly-retagged `latest` tag
- `open-watcom-v2-unwrapped`: Upstream provides monthly `YYYY-MM-DD-Build`, and constantly-retagged `Current-build`, `Last-CI-build` & `Coverity-scan` tags
  - Potentially a use case for `tagFormat` if `gitUpdater` supported it
- `nelua`: Upstream provides a very stale `latest` tag, and a single random `YYYYMMDD` tag from a month ago. Not sure what upstream's strategy is, and there was no compatible tag for the longest time, so keeping it at `0` to be safe.
- `c2ffi`: Upstream provided tags matching their LLVM base version, but stopped doing so 2 years ago. The full name for the current version would be `c2ffi-llvm-16.0.0-12.0.0.0-unstable-2023-11-18`… which is pure nonsense.
- `lua{51,52,53,54,jit}Packages.luarocks-nix`: The base `luarocks` provides consistent tags. `nix-community/luarocks-nix` only merges their upstream periodically and doesn't inherit the tags anymore, so the tags on that repo are lying. So I felt it made the most sense to not engage with the versions & tags and hardcode `0`. For reference:
  - Latest inherited tag from upstream luarocks: `v3.7.0`, 2021-04-13
  - Latest custom tag: `nix_v3.5.0-1`, 2021-07-28
  - Latest luarocks version [actually merged into the tree](https://github.com/nix-community/luarocks-nix/commit/a1bcd18dd3a61b67d595224536ab0cfe6bd59287): `v3.9.2`, 2022-12-08
- `nix-search-cli`: Almost every commit is tagged as `release-<unix timestamp>-<commit>`, software doesn't seem to keep track of its version in any way. Hardcoded `0` matches the upstream intention the closest IMO.
