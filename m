From: "lyynd" <lyynd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix silent option... again
Date: Tue, 06 May 2025 11:34:46 +0000
Message-ID: <402399.c2854241292@nixpkgs.nixlore.dev>
In-Reply-To: <402399@nixpkgs.nixlore.dev>
References: <402399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402399#issuecomment-2854241292
X-GitHub-Login: lyynd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output of `direnv hook fish` for example contains reference (path) to `direnv` itself. But this is the path of the original package, not the wrapped one, because (I assume) `wrapProgram` does not rewrite paths inside the binary.
It never worked for me on `fish` and `bash` after the change which added the wrapper, but `xonsh` works right now (because it does not use the hooks from `direnv`).
