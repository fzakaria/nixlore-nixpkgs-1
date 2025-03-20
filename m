From: "opsroller" <opsroller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin
Date: Thu, 20 Mar 2025 23:15:59 +0000
Message-ID: <391407.c2741864555@nixpkgs.nixlore.dev>
In-Reply-To: <391407@nixpkgs.nixlore.dev>
References: <391407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391407#issuecomment-2741864555
X-GitHub-Login: opsroller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > and LSP is working perfectly.
> 
> Well, in that case your lsp client simply isn't monitoring changes to the filesystem (or the monitoring happens outside of Emacs, both of which are mildly bad situations).
> 
> There's simply no way for vanilla Emacs to monitor more than 1024 files on MacOS, so the only answer to "why it works on my machine" is "it doesn't either, you just must've not noticed".
> 
> > I suspect that you have an error with the language server itself and not emacs
> 
> As I said, this is not a "me problem" - if you Google for `emacs macos too many files` you'll find tons of people saying the same stuff, across different lsp clients (rust-analyzer in my case, though).

My LSP Server is a completely `different` process than emacs, which is exactly why I think this patch is not up to snuff.

And finally, Emacs is NOT LSP, so why we're spaghettifying the solution is whats got me tripping.
