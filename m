From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opt-in for running `installCheckPhase` on cross builds
Date: Thu, 18 Jan 2024 07:41:59 +0000
Message-ID: <273110.c1897956054@nixpkgs.nixlore.dev>
In-Reply-To: <273110@nixpkgs.nixlore.dev>
References: <273110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273110#issuecomment-1897956054
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO emulation is a fragile hack, and we should only be using it where it's absolutely necessary. I don't think install checks rise to that bar.

:+1:

> Some thoughts on how to tackle that issue:

- Use [EBBB derivations](https://github.com/NixOS/rfcs/pull/92) to put the `installCheckPhase` in a separate derivation with `system` set to the `hostPlatform` so it is dispatched to a builder that can run it natively.

Most people cross-compile not because they have *zero* machines of the `hostPlatform` type, but rather because they have *lots* of compute power of some other type.
