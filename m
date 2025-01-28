From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor: support other registries
Date: Tue, 28 Jan 2025 14:19:34 +0000
Message-ID: <377558.c2619136835@nixpkgs.nixlore.dev>
In-Reply-To: <377558@nixpkgs.nixlore.dev>
References: <377558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377558#issuecomment-2619136835
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put this in the `~/.cargo/config.toml` file.
```toml
[source.crates-io]
replace-with = "a-fast-mirror"

[source.a-fast-mirror]
registry = "sparse+https://mirror.example.com/crates.io-index/"
```

Then `cargo build` *outside of nix* will fetch things from `a-fast-mirror`.

Honestly, I am not sure if `fetchCargoTarball` support this.  I did not notice network connection issue before and I do change my ISP recently.

edit: I have no issue with `fetchCargoTarball` because it supports proxy but `fetchCargoVendor` [does not](https://github.com/NixOS/nixpkgs/issues/379829).
