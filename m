From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add applyPatches and support patch directories
Date: Tue, 20 Aug 2024 11:27:15 +0000
Message-ID: <335579.c2298625567@nixpkgs.nixlore.dev>
In-Reply-To: <335579@nixpkgs.nixlore.dev>
References: <335579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335579#issuecomment-2298625567
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about the additional check for excess patches. I’m OK with that, but not sure what a potential implementation should do. E.g. directory can have a `series` file that uses patches from subdirectories, https://salsa.debian.org/js-team/nodejs/-/tree/ae4f839ed39c83815d1da835fbc4852e0e6d9971/debian/patches. Performing a recursive check seems to be expensive.

I think it’s fine to omit the check. It’s a lot easier to miss a patch that should be removed when it’s stored alongside a bunch of other _required_ files that are conditionally included from multiple Nix files. Patch set directory, on the other hand, is functionally equivalent to concatenating multiple patches into single file, and ideally managed with some tooling (be that quilt or manual git format-patch exports).
