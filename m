From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: novops gets built twice
Date: Mon, 26 Aug 2024 15:42:58 +0000
Message-ID: <337466.c2310515085@nixpkgs.nixlore.dev>
In-Reply-To: <337466@nixpkgs.nixlore.dev>
References: <337466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337466#issuecomment-2310515085
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not compiled twice in this case (at least not fully), if you look at list of compiled crates most of them are not the same.
Upstream has `dev-dependencies`:
https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html#development-dependencies
so they are compiled only for the test build:
https://github.com/PierreBeucher/novops/blob/d13a3717c22365b925f6fbc59696d6300ef040ad/Cargo.toml#L64-L66
If package had non-default `checkType` or `checkFeatures` that affected all crates, then it could be full second recompile.
