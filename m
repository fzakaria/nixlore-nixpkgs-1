From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lilypond: modernise, enable docs
Date: Wed, 30 Apr 2025 22:34:37 +0000
Message-ID: <393173.r2808662688@nixpkgs.nixlore.dev>
In-Reply-To: <393173@nixpkgs.nixlore.dev>
References: <393173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393173#pullrequestreview-2808662688
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The script generating documentation fails because the `Makefile` uses `out` variable for a purpose different than the nix builder. You can fix it by explicitly resetting it to empty for make:
```nix
  makeFlags = [ "out=" ];
```
