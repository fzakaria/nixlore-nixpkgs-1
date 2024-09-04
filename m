From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnupatch: 2.7.6 -> 2.7.6-unstable-2024-08-25
Date: Wed, 04 Sep 2024 22:45:33 +0000
Message-ID: <337961.c2330277996@nixpkgs.nixlore.dev>
In-Reply-To: <337961@nixpkgs.nixlore.dev>
References: <337961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337961#issuecomment-2330277996
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is misleading, but the underlying problem seems to be that `pkgs.gnupatch` isn't actually pointing to the definition in `pkgs/by-name`, neither before nor after this PR:

```
nix-repl> builtins.unsafeGetAttrPos "gnupatch" pkgs
{
  column = 33;
  file = "/home/ncasil/src/nixpkgs/pkgs/stdenv/linux/default.nix";
  line = 679;
}
```

Not entirely sure why that happens, because both `all-packages.nix` and `pkgs/by-name` should override stdenv definitions: https://github.com/NixOS/nixpkgs/blob/3c799ef618f8a0ea383898b7e8877fcec4783988/pkgs/top-level/stage.nix#L348-L355
