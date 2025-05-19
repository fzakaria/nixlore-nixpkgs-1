From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Mon, 19 May 2025 15:40:44 +0000
Message-ID: <407434.c2891486713@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#issuecomment-2891486713
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fricklerhandwerk show me

@aMOPel I checked in a bit more detail and it's not ready for a quick wiring, therefore sorry for the distraction.

If you're generally interested, here's where it happens for `lib`:
- [lib-function-docs.nix](https://github.com/NixOS/nixpkgs/blob/master/doc/doc-support/lib-function-docs.nix) invokes `nixdoc` on the library sections passed as parameters
- [package.nix](https://github.com/NixOS/nixpkgs/blob/master/doc/doc-support/package.nix#L58-L61) glues the result into the existing markdown
-  [functions.md](https://github.com/NixOS/nixpkgs/blob/master/doc/functions.md) is where that result is expected and included into the table of contents

We'd need something similar for other collections of functions as well, in this case for build helpers.
