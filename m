From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc on staging
Date: Wed, 12 Jun 2024 18:27:22 +0000
Message-ID: <318674.c2163661028@nixpkgs.nixlore.dev>
In-Reply-To: <318674@nixpkgs.nixlore.dev>
References: <318674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318674#issuecomment-2163661028
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My preference would probably be to guide people towards using an unwrapped compiler in this case then - it's not clear to me what value wrapping a wasm compiler adds, and it would be nicer to avoid the complexity and not start giving people any expectations of a wrapped compiler working as a multi-target compiler. In fact I'd probably advocate the wrapper at least emitting a warning if it detects the `--target` flag being used. If not throw an error entirely.

I'm not sure what's going on with this new rustc error, but I can't see it being related to the `zerocallusedregs` addition.
