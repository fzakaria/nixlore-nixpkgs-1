From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: incomplete caching when a dep with same name is repeated in the lockfile
Date: Mon, 16 Oct 2023 14:57:57 +0000
Message-ID: <261137.c1764671707@nixpkgs.nixlore.dev>
In-Reply-To: <261137@nixpkgs.nixlore.dev>
References: <261137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261137#issuecomment-1764671707
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that nodejs 16 (oldest available in nixpkgs) has the stuff needed:
- crypto: for sha512
- https: to fetch stuff
- fs: to read and write files

And the extra: it's possible to parallize downloads and hashing using promises if desirable.
