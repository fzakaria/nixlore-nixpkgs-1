From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: propagate setSourceRoot
Date: Mon, 29 Apr 2024 19:38:19 +0000
Message-ID: <303217.r2029431106@nixpkgs.nixlore.dev>
In-Reply-To: <303217@nixpkgs.nixlore.dev>
References: <303217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303217#pullrequestreview-2029431106
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

It turns out to cause no rebuild, as `goModules` is an FOD.

Tested with

`nix build --no-link --impure --rebuild --expr "let lib = import ./lib; pkgs = import ./. { }; in (pkgs.expr.overrideAttrs (previousAttrs: { sourceRoot = ''''; setSourceRoot = lib.toShellVar ''sourceRoot'' previousAttrs.sourceRoot; })).goModules" -L`

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
