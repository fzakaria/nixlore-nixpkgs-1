From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: fix strictDeps build
Date: Mon, 13 Jan 2025 13:09:59 +0000
Message-ID: <373209.c2587065373@nixpkgs.nixlore.dev>
In-Reply-To: <373209@nixpkgs.nixlore.dev>
References: <373209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373209#issuecomment-2587065373
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When cross-compiling, should we just put the equivalent native Lua there? Or does that not make sense?

I don't think that would make sense. It needs tu run `$LUA` at configure time, not necessarily at run time. It uses the existing discovered Lua executable to read out the system's default `package.path` (so we can use the same on in the built in internal Lua VM) and also to check for the existence of dependencies. In other words we need the `$host` platform not `$target` platform executable.

Confusingly we *also* optionally use the same value at run time, but only to drive the legacy Lua (instead of Rust) runtime option. The fact that we don't have *two* mechanisms for Lua detection (configure/build time vs. run time) should be considered an upstream bug, but barely relevant since the run time is only a legacy things that I expect nobody uses any more. It can be ignored for the sake of fixing the configure-time cross compilation issue.
