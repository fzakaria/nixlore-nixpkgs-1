From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: generate static executables when isStatic
Date: Sat, 22 Mar 2025 20:56:28 +0000
Message-ID: <390021.c2745684323@nixpkgs.nixlore.dev>
In-Reply-To: <390021@nixpkgs.nixlore.dev>
References: <390021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390021#issuecomment-2745684323
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, in general I think we need to do something about `makeBinaryWrapper` here - agreed. It should build static executables in pkgsStatic, regardless of whether pkgsStatic allows `dlopen()` or not.

I'm just hoping we're not going to lose track of the FreeBSD pkgsStatic case.

> The fact that pkgsStatic for freebsd can't do dynamic stuff is actually entirely intentional (by me even!) so I'll have to get that straightened out.

Can you point me at where this is happening so I can possibly play around a little bit with that? I really want GHC to be able to cross-compile static haskell binaries to FreebSD, that would be so good.
