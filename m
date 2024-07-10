From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.5.0 -> 0.5.1
Date: Wed, 10 Jul 2024 10:44:46 +0000
Message-ID: <324823.c2220172694@nixpkgs.nixlore.dev>
In-Reply-To: <324823@nixpkgs.nixlore.dev>
References: <324823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324823#issuecomment-2220172694
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage

Adding `schemars = ["dep:schemars"]` to the features made it work for me:

```nix
  preBuild = ''
    sed -i crates/ruff_python_ast/Cargo.toml \
      -e '/\[features\]/aschemars = ["dep:schemars"]'
  '';
```

According to [Features - The Cargo Book](https://doc.rust-lang.org/cargo/reference/features.html#optional-dependencies), if a package is marked as optional then this should be implicitly set. I don't know why explicitly specifying it fixes the issue or why it works when you manually build ruff from source.
