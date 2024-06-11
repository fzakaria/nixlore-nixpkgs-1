From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc on staging
Date: Tue, 11 Jun 2024 19:35:07 +0000
Message-ID: <318674.c2161475128@nixpkgs.nixlore.dev>
In-Reply-To: <318674@nixpkgs.nixlore.dev>
References: <318674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318674#issuecomment-2161475128
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird, because `cc-wrapper` is _full_ of things that assume a single specific target platform, which is why I decided we could get away with `hardeningUnsupportedFlagsByTargetPlatform` operating at the `meta` level instead of having to sniff target platform at compiler invocation time (please god no). So really, I'm amazed it works at all.

The simple thing to do here is `hardeningDisable = ["zerocallusedregs"]` for `rustc`, no?

I'm sure you can try it faster than me, already having a half-built toolchain - it'll take me ~12h to bootstrap darwin staging.

(also I really thought I built past `rustc` on macos x86_64 before I merged this...)
