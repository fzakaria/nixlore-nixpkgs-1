From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: clean-up post `stdenvAdapters.useLibsFrom: init`
Date: Thu, 18 Jan 2024 10:44:11 +0000
Message-ID: <281750.rc1457259378@nixpkgs.nixlore.dev>
In-Reply-To: <281750.patch.e515cf0d08a7@nixpkgs.nixlore.dev>
References: <281750@nixpkgs.nixlore.dev> <281750.patch.e515cf0d08a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281750#discussion_r1457259378
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix

As the description mentions, the prime motivation of the cc-wrapper change was to be able to inherit the nixpkgs' default `stdenv`'s libraries (primarily, libstdc++ on {x86_64,aarch64}-linux) in compat stdenvs, e.g. when using an older gcc.

I still find it questionable e.g. to

1. pass `wrappCCWith` the wrapped (g)cc instead of of the unwrapped `lib` output,
2. pass the stdenv instead of the `lib` in `stdenvAdapters.useLibsFrom`.
