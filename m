From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] treewide: pin zig package in top-level instead of the function
Date: Sun, 28 Apr 2024 11:30:17 +0000
Message-ID: <307268.c2081442441@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268#issuecomment-2081442441
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, should we move `zig = zig_0_11;` to aliases, so that every `zig` in Nixpkgs is guaranteed to be overridden?

Since Zig is still too unstable, the rationale we adopted is:

- each package that uses zig should unconditionally set the suitable version for this package at top-level (as shown in this PR);
  - before the by-name hierarchy, we did it inside the expression. Now with by-name, we should do it outside.
- as a convenience (for e.g. `nix-shell` users), the `zig` handler should be set to the latest version we packaged.

I believe setting zig in `aliases.nix` will not be a good move, given the second point above.
