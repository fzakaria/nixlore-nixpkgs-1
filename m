From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl: 2.4.10 -> 2.4.11
Date: Wed, 11 Dec 2024 22:10:09 +0000
Message-ID: <360320.c2537302717@nixpkgs.nixlore.dev>
In-Reply-To: <360320@nixpkgs.nixlore.dev>
References: <360320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360320#issuecomment-2537302717
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I was not aware or this problem during the lisp modules refactor. It is probably caused by the fact that `wrapLisp` is the one adding `pkgs` - overrideAttrs is a lower level call - because of which, currently it's needed to call `wrapLisp` again when overriding. Nowadays, with `finalAttrs.finalPackage`, maybe we should move that `pkgs` attribute into `sbcl.passthru`? Then `overrideAttrs` would do the right thing. I had some initial patch for that somewhere...
