From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gopls` can not work in project with go mod `go 1.22`
Date: Mon, 04 Mar 2024 06:15:21 +0000
Message-ID: <293180.c1975805960@nixpkgs.nixlore.dev>
In-Reply-To: <293180@nixpkgs.nixlore.dev>
References: <293180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293180#issuecomment-1975805960
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using https://github.com/sumnerevans/nixpkgs-290212 looks like if gopls is built with go_1_22,  it works on projects with go.mod 1.21

so easiest fix is to just bump `buildGoModule` for `gopls` ang `golangci-lint` .
I would prefer to avoid adding something like `go_latest` and `buildGoLatestModule`, but maybe there is no better way

or we could namespace tools under go itself

eg `go.gopls`, and `go_1_21.gopls`, but then not sure how users will know about those, and toplevel `gopls` will still exists and still needs to be updated to point to "latest"
