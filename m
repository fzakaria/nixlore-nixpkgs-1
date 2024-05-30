From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] wrapCC, wrapBintools: use absolute paths
Date: Thu, 30 May 2024 09:11:26 +0000
Message-ID: <314920.c2139111872@nixpkgs.nixlore.dev>
In-Reply-To: <314920@nixpkgs.nixlore.dev>
References: <314920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314920#issuecomment-2139111872
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That obviously doesn’t work e.g. when build and host platform have the same C compiler name because only the first program from PATH is used

Yeah, I'm not a big fan of absolute paths as they tend to leak everywhere as you have discovered and sometimes are not even supported by the build systems. But if there is no better solution then it might be a reasonable workaround.

Ideally I would say that `targetPrefix` should differ for different enough targets. Otherwise you have to use other means to convince autoconf that `./configure --build=foo --host=foo` is a cross-compilation. It breaks many assumptions in both upstream packages and in `nixpkgs` downstream. At least in `nixpkgs` `isStatic` looks very different from `!isStatic` as they don't share much of `/nix/store` (even if both targets are `musl`). But changing `targetPrefix` for those is a big (and somewhat controversial) change as well.
