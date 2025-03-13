From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Thu, 13 Mar 2025 10:44:06 +0000
Message-ID: <384691.c2720795306@nixpkgs.nixlore.dev>
In-Reply-To: <384691@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#issuecomment-2720795306
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 384691`

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- ioq3-scion
- ioquake3
- mumble
- murmur
- quake3demo

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- ioq3-scion

  :white_check_mark: 1 package built:

- mumble

`ioq3-scion` was blocked from compilation on darwin by mumble not building on darwin. Now that it does, it fails for an unrelated reason:
```log
/tmp/nix-build-pan-bindings.drv-0/source/cpp/pan.cpp:343:20: error: exception specification in declaration does not match previous declaration
  343 | ListenSockAdapter::ListenSockAdapter(GoHandle handle) noexcept
      |                    ^
/tmp/nix-build-pan-bindings.drv-0/source/include/pan/pan.hpp:305:5: note: previous declaration is here
  305 |     ListenSockAdapter(GoHandle handle);
      |     ^
```
I am pretty sure that mumble is not to blame for this, so I lean towards ignoring this for now and letting someone else fix this. On Linux it continues to build fine.
