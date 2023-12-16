From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: embed paths for cross-compilation toolchains
Date: Sat, 16 Dec 2023 11:30:41 +0000
Message-ID: <274565.c1858795528@nixpkgs.nixlore.dev>
In-Reply-To: <274565@nixpkgs.nixlore.dev>
References: <274565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274565#issuecomment-1858795528
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR still not addresses the issues you encountered: What it does, as of now, is provide the toolchain for cross-compilation, *i. e.*, set the correct paths for make variables with the tools paths that are embedded in the `hare` binary.

I think both `1` and `2` may be addressed by the setup hook: the former just needs that hare's third party libraries are added to HAREPATH when they are not only `nativeBuildInputs`, but also on `buildInputs`; ~while the latter may be addressed by passing `a <arch>` to the `HAREFLAGS` environment variable~ doubled check with the current version of `hare` on nixpkgs and `HAREFLAGS` does not seem to change `hare`'s behavior.

Fixed `1` by adding the following to the setup-hook:
```bash
addEnvHooks "${targetOffset:?}" addHarepath
```
