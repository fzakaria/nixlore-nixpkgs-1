From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gopls` can not work in project with go mod `go 1.22`
Date: Mon, 04 Mar 2024 08:02:24 +0000
Message-ID: <293180.c1975938096@nixpkgs.nixlore.dev>
In-Reply-To: <293180@nixpkgs.nixlore.dev>
References: <293180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293180#issuecomment-1975938096
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so easiest fix is to just bump buildGoModule for gopls ang golangci-lint .
I would prefer to avoid adding something like go_latest and buildGoLatestModule, but maybe there is no better way

I still don't think this is the right approach. Packages that currently don't work with Go 1.22.0 won't work with 1.22.1 either. Upstream must implement the support for the next minor version, so the constraint in toolchain is closely related to the package itself. That's why the package that depends on an older version of  Go should explicitly pin that toolchain so that we can just use the latest Go release by default.

This will also save us work in the long term, as we wouldn't introduce a new group of Go packages that need special treatment (be it with buildGoLatestModule or setting latest manual). Packages will still need to pin 1.21 if we update default later.
