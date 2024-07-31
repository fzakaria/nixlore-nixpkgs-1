From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.grep-ast: init at 0.3.3
Date: Wed, 31 Jul 2024 14:09:21 +0000
Message-ID: <331173.c2260618174@nixpkgs.nixlore.dev>
In-Reply-To: <331173@nixpkgs.nixlore.dev>
References: <331173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331173#issuecomment-2260618174
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so this is a sticky wicket. I developed this against nixos-24.05 initially. Looks like what we're uncovering is a few things:

* This package depends on tree-sitter-languages, which was just added to the current nixos-unstable. However, it depends on tree-sitter0_21. That is pinned to < Python 3.12 due to dependencies on distutils.
* tree-sitter 0.21.1 allowed using it for >= Python 3.12, if distutils is transmitted with the package as a dependency. The version in nixpkgs is 0.21.3 already, but the nix `disabled` flag for the tree-sitter0_21 package still limits it to only building for < 3.12

What I don't know is: is it appropriate for me to make that change to tree-sitter0_21 as part of this PR? It would unblock this to allow it to build on Python 3.12. It is a relatively small change. I'm going to push it up with this branch. Please let me know if it is not appropriate to make that change as part of this PR.

All of this is a problem because the tree-sitter-languages package is unmaintained upstream, despite being newly added to nix in the current cycle.
