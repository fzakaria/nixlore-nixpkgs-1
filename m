From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collect and add to PATH runtimeinputs of neovim plugin dependencies
Date: Sun, 03 Nov 2024 22:38:13 +0000
Message-ID: <352738.c2453603182@nixpkgs.nixlore.dev>
In-Reply-To: <352738@nixpkgs.nixlore.dev>
References: <352738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352738#issuecomment-2453603182
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm guessing this only applies to runtime dependencies like C libraries that are called via FFI? For things like language servers, I wouldn't want a Neovim plugin resulting in those being pulled and added to the PATH. I typically add them to devShells.

No I think we are talking about any exe dependency that could go on the PATH, including LSPs.

However we are only talking about the PATH defined by nvim's wrapper script. Outside of neovim your PATH would be unmodified.

Conceptually, a wrapper script functions similarly to a nix shell. Primarily, it serves to define the environment needed to run the program (nvim).

You raise a good point regarding how things should work when an end-user wants to provide dependencies in an impure way, by having them available in the wider environment.

Maybe such users should be telling the nvim wrapper to not provide specific dependencies?
