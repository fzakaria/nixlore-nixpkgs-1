From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid top-level `with ...;` in `pkgs/development/lisp*`
Date: Thu, 28 Mar 2024 15:48:20 +0000
Message-ID: <299241.c2025543613@nixpkgs.nixlore.dev>
In-Reply-To: <299241@nixpkgs.nixlore.dev>
References: <299241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299241#issuecomment-2025543613
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, I find a `with` scope going over 90% of the lines of the file, mixed in with use of `pkgs.` within that scope to not be code I wish to produce. I can't apply that opinionated feedback in this PR, as it's not an opinion I share.

The only place I find `with` to make sense is where the scope is minimal: a list, a small set like `meta`, the like. To me, _that's_ a judicious use. If it scrolls off the screen while reading the file, or won't be present in the diff because it's far away, it's effectively a top-level `with`... and I would avoid it.

You can see evidence of that confusion when code authors introduce smaller with scopes that were already covered by some larger one. `with lib` at the top scope, followed by `with lib` in the `meta` section. Use of `pkgs.` in a list when there's a top-level `with pkgs;`.

The other possible use of `with pkgs;` that I could have transformed in this PR is putting `with pkgs;` in front of every `nativeBuildInputs` or `buildInputs`. I chose not to do that since virtually every one of these lists contain just one member, and adding `pkgs.` is shorter. It's kind of nit-picky, but shorter is better in this case I feel!
