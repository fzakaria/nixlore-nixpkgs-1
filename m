From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc on staging
Date: Wed, 12 Jun 2024 09:02:12 +0000
Message-ID: <318674.c2162488860@nixpkgs.nixlore.dev>
In-Reply-To: <318674@nixpkgs.nixlore.dev>
References: <318674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318674#issuecomment-2162488860
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's weird, because `cc-wrapper` is _full_ of things that assume a single specific target platform, which is why I decided we could get away with `hardeningUnsupportedFlagsByTargetPlatform` operating at the `meta` level instead of having to sniff target platform at compiler invocation time (please god no). So really, I'm amazed it works at all.

Most of them are just irrelevant for weird targets like bpf or wasm32-unknown-unknown, and get ignored.  It's only recently that Clang has started producing errors rather than either warning or ignoring them.  I think it's a good experience if we're able to support at least those targets, because it's not like there's a bpf stdenv.
