From: "thom-cameron" <thom-cameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_darkman_1.5.4_=E2=86=92_2.0.1?=
Date: Wed, 05 Jun 2024 09:28:33 +0000
Message-ID: <317206.c2149323229@nixpkgs.nixlore.dev>
In-Reply-To: <317206@nixpkgs.nixlore.dev>
References: <317206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317206#issuecomment-2149323229
X-GitHub-Login: thom-cameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had a go at updating this but failed at the same point as [the nixpkgs-update bot](https://nixpkgs-update-logs.nix-community.org/darkman/2024-05-29.log). I don't know enough about nix or go to take it any further right now though.

The `buildGoModule` part of the go language framework seems to be using a really old version of go (1.16) to try to build the package, which is not able to compile the code:

```
darkman> vendor/github.com/rxwycdh/rxhash/rxhash.go:101:13: predeclared any requires go1.18 or later (-lang was set to go1.16; check go.mod)
darkman> vendor/github.com/rxwycdh/rxhash/rxhash.go:52:12: too many errors
darkman> make: *** [Makefile:12: darkman] Error 1
error: builder for '/nix/store/rsrhb7kydp66zdanx27q65pyg3rxdjmm-darkman-2.0.1.drv' failed with exit code 2
```
