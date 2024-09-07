From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security-wrapper: Fix dependencies
Date: Sat, 07 Sep 2024 19:57:51 +0000
Message-ID: <338432.c2336424671@nixpkgs.nixlore.dev>
In-Reply-To: <338432@nixpkgs.nixlore.dev>
References: <338432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338432#issuecomment-2336424671
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I also think the current approach is correct and it cross-compiles fine. Is there any case where this fixed the build for you?
> 
> It's not a build issue. It's a dependency issue. Nix treats the linux headers like a library and enforces their presence at runtime, which is bogus. The security wrappers don't require the linux headers at runtime.
> 
> Maybe buildInputs is right, but linuxHeaders has to produce a "dev" output instead of an "out" output?

Is there any string reference inside the wrappers that may cause this top happen? This is not normal behavior of buildInputs. You can run `strings` on the binaries.
