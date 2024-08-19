From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] phosh: 0.39.0 -> 0.41.0, feedbackd: 0.2.0 -> 0.4.1, squeekboard: 1.38.0 -> 1.41.0, gmobile: init at 0.2.1
Date: Mon, 19 Aug 2024 10:58:36 +0000
Message-ID: <329938.c2296295971@nixpkgs.nixlore.dev>
In-Reply-To: <329938@nixpkgs.nixlore.dev>
References: <329938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329938#issuecomment-2296295971
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected to me, sort of.

It is expected that the `umockdev` dependency gets removed when `doCheck = false`. But then it shouldn't need umockdev because it shouldn't be trying to build the `tests` subdirectory.

Try adding this @donovanglover @Luflosi:

```nix
  mesonFlags = [
    # ... snip ... already existing flags
    (lib.mesonEnable "tests" doCheck)  # NB: finalAttrs.doCheck would be better
  ];
```

Edit: Check out `mesonFlags` for the Phosh package. Now I remember adding the `-Dtests=` line because I noticed that the tests were getting built (which was quite slow), even when `doCheck = false`.
