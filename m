From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] antora-lunr-extension: init at 1.0.0-alpha.8
Date: Tue, 08 Oct 2024 17:47:34 +0000
Message-ID: <332341.c2400472202@nixpkgs.nixlore.dev>
In-Reply-To: <332341@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341#issuecomment-2400472202
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We don't need any of that; the repository is empty.

In that case, should the `deterministic-git` call not also be removed in the `flutter` module, or at least in `pkgs/development/compilers/flutter/flutter.nix`:

```console
$ git checkout --quiet 8885a1e21ad43f8031c738a08029cd1d4dcbc2f7 && rg deterministic-git
pkgs/development/compilers/flutter/flutter.nix:        (. '${../../../build-support/fetchgit/deterministic-git}'; make_deterministic_repo .)
pkgs/development/compilers/flutter/engine/source.nix:    source ${../../../../build-support/fetchgit/deterministic-git}
```

If yes, I can submit a PR for this.

Here is the PR introducing `deterministic-git`: https://github.com/NixOS/nixpkgs/pull/147107.
