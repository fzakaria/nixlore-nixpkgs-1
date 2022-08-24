From: "aameen-tulip" <aameen-tulip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconsistent package versioning
Date: Wed, 24 Aug 2022 15:40:49 +0000
Message-ID: <295045.c1988795033@nixpkgs.nixlore.dev>
In-Reply-To: <295045@nixpkgs.nixlore.dev>
References: <295045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295045#issuecomment-1988795033
X-GitHub-Login: aameen-tulip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two package-set version key approaches I used were:
`pkgs.someScope.foo.v1_0_1` ( "group-by" ) and `pkgs."someScope/foo/1.0.01"` ( "pkg-keys" ) were two patterns I had used. pkg-keys were easier to `mapAttrs` over; but in a REPL having to quote sucks.
In both cases I made aliases `pkgs.foo` an alias of a marked "default" ( usually latest ) of the fully qualified name.
For aliasing the "group-by" form was sort of problematic ( I kept botching overlays because of the multiple sub-scopes ).
