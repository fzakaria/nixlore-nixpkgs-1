From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nv-codec-headers: adopt and refactor
Date: Mon, 12 Feb 2024 17:53:02 +0000
Message-ID: <287918.c1939243084@nixpkgs.nixlore.dev>
In-Reply-To: <287918@nixpkgs.nixlore.dev>
References: <287918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287918#issuecomment-1939243084
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a bug I'm afraid! To CI, the `nv-codec-headers-9` looks just like a new package defined with `pkgs.callPackage`.

Since `pkgs/by-name` can't yet handle package sets, I recommend refactoring this to:

```nix
  inherit (callPackages ../development/libraries/nv-codec-headers { })
    nv-codec-headers-9 nv-codec-headers-10;
```

or if you want to also expose the set of versions:

```nix
  nv-codec-headers-versions = callPackages ../development/libraries/nv-codec-headers { };
  inherit (nv-codec-headers-versions)
    nv-codec-headers-9 nv-codec-headers-10;
```

See also https://github.com/NixOS/nixpkgs/pull/285922#issuecomment-1925940231 or https://github.com/NixOS/nixpkgs/pull/287081 for some discussion on this.
