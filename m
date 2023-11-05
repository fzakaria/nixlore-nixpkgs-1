From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_16.compiler-rt: fix FreeBSD build
Date: Sun, 05 Nov 2023 09:19:48 +0000
Message-ID: <265490.c1793670622@nixpkgs.nixlore.dev>
In-Reply-To: <265490@nixpkgs.nixlore.dev>
References: <265490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265490#issuecomment-1793670622
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I was wrong about what was going on here for both FreeBSD and wasm.  The files don't already exist, and they end up not being present at all.  The reason I thought they did is that ln failed with EEXISTS, but that turns out to be because of nullglob, ln would just create a broken symlink in the current directory the first time it was run for a particular path in $out, and the second time, it would fail because that symlink already exists.

This needs to be rewritten to be less confusing, and we need to check whether there are paths we should be linking for wasm and FreeBSD.
