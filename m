From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc984: self-bootstrap on aarch64 musl
Date: Sat, 05 Apr 2025 11:50:22 +0000
Message-ID: <395724.c2780680850@nixpkgs.nixlore.dev>
In-Reply-To: <395724@nixpkgs.nixlore.dev>
References: <395724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395724#issuecomment-2780680850
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've left every other platform bootstrapping 9.8 with 9.6. Is that the right thing to do, or would it be better to bootstrap with 9.8 across the board for consistency?

If possible, this is preferrable, I think, but we probably don't have to change this right away (maybe do it via staging later?). Bootstrapping GHC is quite fragile (e.g. some weird RTS stuff needs to match), so everything not tested/supported by upstream may break even between minor versions (we've experienced this with self bootstrapping in the past). Since aarch64-musl isn't really exercised on CI as prominently as other platforms, it's probably best to always use the self bootstrapping path to avoid accidental regressions. For the obscure targets e.g. powerpc and armv7l that need to use a source built GHC, it's necessary to keep using 9.6, of course.



> I haven't made any attempt to factor out common stuff between the expressions for the bootstrap binaries, as it doesn't look like this has been done before. They also all seem to need slightly different fixups, and them presumably very limited maintenance thereafter, so probably not worth it?

Yes, this has been my conclusion so far. I think going forward we can probably make a common expression since all bindists are theoretically produced in the same way since 9.6, but I haven't had time to look into it yet.
