From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.5.0 -> 0.5.1
Date: Wed, 10 Jul 2024 21:22:41 +0000
Message-ID: <324823.c2221510166@nixpkgs.nixlore.dev>
In-Reply-To: <324823@nixpkgs.nixlore.dev>
References: <324823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324823#issuecomment-2221510166
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in the [upstream PR](https://github.com/astral-sh/ruff/pull/12275#issuecomment-2221245280), It should be enough to patch the package with:

```nix
  # Fix compatibility with cargo-auditable
  # See: https://github.com/astral-sh/ruff/pull/12275#issuecomment-2221245280
  preBuild = ''
    sed -i 's/dep:schemars/schemars/' crates/ruff_python_ast/Cargo.toml
  '';
```

This is necessary at least for now until compatibility with cargo-auditable is fixed upstream.
