From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovide (both nixpkgs-23.11 and nixpkgs-unstable) on x86_64-darwin
Date: Tue, 19 Mar 2024 17:31:15 +0000
Message-ID: <290611.c2007758879@nixpkgs.nixlore.dev>
In-Reply-To: <290611@nixpkgs.nixlore.dev>
References: <290611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290611#issuecomment-2007758879
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

neovide requires https://github.com/NixOS/nixpkgs/pull/287609 plus a PR I haven’t opened yet to add `rustPlatform.overrideSDK` (or something similar).

The gist of it is `rustPlatform` uses the top-level `rust` package to specify `CC_HOST` and a bunch of other compiler-related environment variables. Just overriding the SDK in the stdenv is not enough because those variables still point to the wrong clang.

The other aspect is the current `overrideSDK` has some limitations that prevent it from working correctly for certain applications (e.g., lapce fails to build because `overrideSDK` doesn’t override the frameworks propagated by `wrapGAppsHook`). https://github.com/NixOS/nixpkgs/pull/287609 fixes the limitations, but I’m currently working through severe evaluation performance regressions.
