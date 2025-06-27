From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.2.2 -> 1.3.2
Date: Fri, 27 Jun 2025 18:16:49 +0000
Message-ID: <409698.rc2172616831@nixpkgs.nixlore.dev>
In-Reply-To: <409698.patch.614c04f52553@nixpkgs.nixlore.dev>
References: <409698@nixpkgs.nixlore.dev> <409698.patch.614c04f52553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409698#discussion_r2172616831
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix

[Line 99](https://github.com/NixOS/nixpkgs/blob/34a4291673d9f32998f9cf3a78e2167c1a41cd84/pkgs/development/python-modules/duckdb/default.nix#L99) has `meta = with lib; {`. Please remove `with lib;` and use `lib.licenses.mit` and `with lib.maintainers`

Putting in all of `lib` via `with lib` turns out to be expensive, so we clean it up when updating.
