From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `setup.sh` Developer Experience
Date: Wed, 07 Sep 2022 17:04:31 +0000
Message-ID: <295037.c1988793860@nixpkgs.nixlore.dev>
In-Reply-To: <295037@nixpkgs.nixlore.dev>
References: <295037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295037#issuecomment-1988793860
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  a way to try override setup.sh for a single derivation, to allow experimentation (shortest feedback cycle while working on the implementation)

https://github.com/NixOS/nixpkgs/blob/0446732359536566de33d8893bd4c682174e31e2/pkgs/stdenv/adapters.nix#L45-L53
```nix
  # Override the setup script of stdenv.  Useful for testing new
  # versions of the setup script without causing a rebuild of
  # everything.
  #
  # Example:
  #   randomPkg = import ../bla { ...
  #     stdenv = overrideSetup stdenv ../stdenv/generic/setup-latest.sh;
  #   };
  overrideSetup = stdenv: setupScript: stdenv.override { inherit setupScript; };
```

or `stdenv.override { setupScript = ./pkgs/stdenv/generic/setup.sh; }`
