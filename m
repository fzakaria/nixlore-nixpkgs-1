From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portaudio: apple-sdk migration
Date: Mon, 04 Nov 2024 13:29:39 +0000
Message-ID: <353078.c2454721481@nixpkgs.nixlore.dev>
In-Reply-To: <353078@nixpkgs.nixlore.dev>
References: <353078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353078#issuecomment-2454721481
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar  `apple-sdk` is coming from Darwin's `stdenv` itself now, as @emilazy pointed out,  it's an `extraBuildInput` according to this (hopefully I am looking at the right bit):

https://github.com/NixOS/nixpkgs/blob/2f45b7ffd7297dd721a747e8d8399abb84ccf1ab/pkgs/stdenv/darwin/default.nix

In other packages requiring `apple-sdk_11` (i.e. games that require Metal), I add that to the build inputs, and it overrides `apple-sdk`, so I think this approach would work.

Tagging also @reckenrode as he may have more insights - what would be the idiomatic/recommended  way to override the implicit `apple-sdk` with `apple-sdk_11` in derivations?


Sorry for the confusion, just trying to understand what the best pattern would be with the new stdenv rewrite.
