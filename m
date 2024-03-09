From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage has excessive dependency rebuilds in `checkPhase` for unclear reasons
Date: Sat, 09 Mar 2024 02:12:27 +0000
Message-ID: <291222.c1986694044@nixpkgs.nixlore.dev>
In-Reply-To: <291222@nixpkgs.nixlore.dev>
References: <291222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291222#issuecomment-1986694044
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you compare `pkgs/build-support/rust/hooks/cargo-{build,check}-hook.sh`, cargo build is prefixed with `@setEnv@` while `cargo test` is not.

currently seeing if i can fix things by changing that.
