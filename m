From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Python venv creation
Date: Sun, 24 Nov 2024 11:14:33 +0000
Message-ID: <326094.c2495945258@nixpkgs.nixlore.dev>
In-Reply-To: <326094@nixpkgs.nixlore.dev>
References: <326094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326094#issuecomment-2495945258
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay different idea, what if `wrap-python.nix` creates a `nix-support/site-packages/<python-version>/...` directory with symlinks to what would be hardcoded in the executable. There would still be a preamble but it would just add that directory using `addsitedir` which would simplify things a lot. Then if you move the executable you unlink it from its dependencies, which once again solves the problem of having to delete the preamble when building a `venv`. I think this approach is cleaner in general but would add a directory with symlinks to every single store path which is wrapped by `wrap-python.nix`. It would also need changes in `python3.withPackages` to accommodate the need to merge that. Or we could rely on `nix-support/propagated-build-inputs`. What do people think? I'll implement some of these this evening to actually test whether they work.
