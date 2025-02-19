From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule: default to 1.24
Date: Wed, 19 Feb 2025 09:20:21 +0000
Message-ID: <381448.c2668019787@nixpkgs.nixlore.dev>
In-Reply-To: <381448@nixpkgs.nixlore.dev>
References: <381448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381448#issuecomment-2668019787
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A change with go 1.24: the [ldflags](https://pkg.go.dev/cmd/link) have changed a bit. It now says `-s` implies `-w`. 

That was already stated in the Go 1.22 changelog: https://tip.golang.org/doc/go1.22#linker

> That might be needed to be accounted for in the `buildGoModule` which defaults to having both `-s` and `-w`

And this is wrong. `buildGoModule` doesn't set `-w` nor `-s`, but many packages do. Setting `-s -w` where `-s` would be enough does no harm.

Also see https://github.com/NixOS/nixpkgs/issues/346380.
