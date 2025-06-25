From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: perl540Packages.XMLSAX (cross-compilation)
Date: Wed, 25 Jun 2025 09:51:43 +0000
Message-ID: <419409.c3004149430@nixpkgs.nixlore.dev>
In-Reply-To: <419409@nixpkgs.nixlore.dev>
References: <419409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419409#issuecomment-3004149430
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed it!

The cause of the error was that upstream [Makefile.PL](https://metacpan.org/release/GRANTM/XML-SAX-1.02/source/Makefile.PL#L56) appends a generated `Makefile` with an extra section that directly invokes a `perl` binary.

Gonna open a PR a bit later.
