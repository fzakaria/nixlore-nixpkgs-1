From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLinux: Fix result derivation overriding with `passthru` via `stdenv.mkDerivation` instead of `lib.extendDerivation`
Date: Mon, 26 Feb 2024 19:46:05 +0000
Message-ID: <288154.r1901852446@nixpkgs.nixlore.dev>
In-Reply-To: <288154@nixpkgs.nixlore.dev>
References: <288154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288154#pullrequestreview-1901852446
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested this and it seems to be working well, nice job! And it's much nicer than by previous attempt :smile: 

For future reference, an example of what works now is testing kernel overrides like this:
```nix
(linuxPackages.kernel.overrideAttrs (old: {
  # Some changes
})).tests
```

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
