From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce stub-ld build time closure
Date: Sat, 07 Mar 2026 13:01:31 +0000
Message-ID: <373776.c4016435107@nixpkgs.nixlore.dev>
In-Reply-To: <373776@nixpkgs.nixlore.dev>
References: <373776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373776#issuecomment-4016435107
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been toying with M2 from the new `stage0-posix` bootstrap path nixpkgs recently switched to. It looks like the x86_64 version can cross-compile a static i686 binary without *any* additional build dependencies. And it's already in the dependency path of stdenv on x86_64. (Even if it wasn't, it's bootstrappable from nothing in a few seconds.) It has a minimal libc ready to go. No `fprintf`, but it has `fputs`, which is plenty for what stub-ld needs.
