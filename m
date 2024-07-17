From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: make shell.nix files not use top-level `with` statement
Date: Wed, 17 Jul 2024 14:32:52 +0000
Message-ID: <327553.c2233476312@nixpkgs.nixlore.dev>
In-Reply-To: <327553@nixpkgs.nixlore.dev>
References: <327553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327553#issuecomment-2233476312
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will work for `nix-shell` and `nix-build` due to their "autocall" semantics, but will break setups where people import `shell.nix` from some other expression. @philiptaron please find and ask maintainers who use this whether this change is okay, or refactor the change such that the code doesn't become a function.
