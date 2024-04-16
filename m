From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] handheld-daemon: 1.1.0 -> 2.6.4
Date: Tue, 16 Apr 2024 19:32:27 +0000
Message-ID: <303846.c2059792157@nixpkgs.nixlore.dev>
In-Reply-To: <303846@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846#issuecomment-2059792157
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the comment states, this was originally cargo-culted from @AndersonTorres's `postPatch` in `hid`; however:

```nix
    # handheld-daemon contains a fork of the python module `hid`, so this hook
    # is borrowed from the `hid` derivation.
    substituteInPlace src/hhd/controller/lib/hid.py \
      --replace-fail libhidapi ${hidapi}/lib/libhidapi
    hidapi=${hidapi}/lib/
    test -d $hidapi || { echo "ERROR: $hidapi doesn't exist, please update/fix this build expression."; exit 1; }
```

uses `hidapi`, then defines it, then tests for it (after it's already been used).  

The `hidapi` declaration should come first (and fixed-up as necessary so you don't end up with any weirdness like `/lib/lib`).
