From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages: update on 2024-08-07
Date: Wed, 07 Aug 2024 21:50:31 +0000
Message-ID: <333087.c2274410446@nixpkgs.nixlore.dev>
In-Reply-To: <333087@nixpkgs.nixlore.dev>
References: <333087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333087#issuecomment-2274410446
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  value: Failed to create directory "/homeless-shelter/.cache/tree-sitter/lock"

This could be fixed with a `export HOME=$(mktemp -d)"` in the `preBuild`.

Not sure why it's expecting a `HOME` though :thinking:
Perhaps there's a way to prevent tree-sitter-cli from trying to use a cache.
