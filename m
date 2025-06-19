From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdwarf: 0.11.1 -> 2.0.0, cpptrace: 0.8.3 -> 1.0.1
Date: Thu, 19 Jun 2025 19:34:31 +0000
Message-ID: <418194.c2988985385@nixpkgs.nixlore.dev>
In-Reply-To: <418194@nixpkgs.nixlore.dev>
References: <418194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418194#issuecomment-2988985385
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did notice that all the "static" stuff in the derivation doesn't work

Yeah, the library itself can't be used from static executables (since getting backtraces without a dynamic linker can't really be done), so `isStatic` won't work. But the library itself can be built as a static archive.
