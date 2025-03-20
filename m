From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin
Date: Thu, 20 Mar 2025 23:13:16 +0000
Message-ID: <391407.c2741861590@nixpkgs.nixlore.dev>
In-Reply-To: <391407@nixpkgs.nixlore.dev>
References: <391407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391407#issuecomment-2741861590
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and LSP is working perfectly.

Well, in that case your lsp client simply isn't monitoring changes to the filesystem (or the monitoring happens outside of Emacs, both of which are mildly out-of-the-specification bad situations).

There's simply no way for vanilla Emacs to monitor more than 1024 files on MacOS, so the only answer to "why it works on my machine" is "it doesn't either, you just must've not noticed".

> I suspect that you have an error with the language server itself and not emacs

This is not a "me problem" - if you Google for `emacs macos too many files` you'll find tons of people saying the same stuff, across different lsp clients (rust-analyzer in my case, though).
