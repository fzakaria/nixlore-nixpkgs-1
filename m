From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.32.0 -> 0.33.0
Date: Sat, 12 Oct 2024 09:23:22 +0000
Message-ID: <341170.c2408473216@nixpkgs.nixlore.dev>
In-Reply-To: <341170@nixpkgs.nixlore.dev>
References: <341170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341170#issuecomment-2408473216
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also managed to reproduce the issue locally. The core of the issue is indeed that while TinyGo supports Go 1.23, it was compiled using Go 1.22 and therefore didn't support all language features and therefore couldn't compile Go 1.23 code.

I made a PR to make issues like these much clearer: https://github.com/tinygo-org/tinygo/pull/4520

@nagy would it be reasonable to specify a different Go version for TinyGo, e.g. by using `buildGo123Module`? That would make sure TinyGo is always built with the Go version it expects. (A newer version than it supports is fine, but a too-old version means the `tinygo` binary can't compile newer code).
