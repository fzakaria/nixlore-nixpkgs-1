From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyperscan: replace with `vectorscan`
Date: Sat, 09 May 2026 15:51:48 +0000
Message-ID: <310772.c4412919341@nixpkgs.nixlore.dev>
In-Reply-To: <310772@nixpkgs.nixlore.dev>
References: <310772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310772#issuecomment-4412919341
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ping and sorry for the late response.

How about switching to the prebuilt PyPI wheels instead of fixing chimera in vectorscan? Upstream's wheels statically bundle vectorscan + chimera + pcre, so we'd avoid the chimera build problem entirely and also gain aarch64 (linux/darwin) support.

This could be done either by converting `python3Packages.hyperscan` to wheel-based, or scoped in `pkgs/by-name/ba/babeldoc/python-hyperscan.nix`. I have no strong preference.

I have a draft local diff that should work, but I couldn't verify the babeldoc build because of unrelated aarch64-darwin breakages in `python3Packages.av` (#514552) and `python3Packages.pymupdf` (#514261), which would require heavy local rebuilds. I'll open a PR once those land.
