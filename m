From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package rye depends on libz
Date: Sat, 01 Jun 2024 11:58:27 +0000
Message-ID: <315823.c2143422614@nixpkgs.nixlore.dev>
In-Reply-To: <315823@nixpkgs.nixlore.dev>
References: <315823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315823#issuecomment-2143422614
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report.
This is a bit tricky indeed. `rye` is downloading (at runtime) its own version of the `uv` and `python` binaries which are of course not patched for use with NixOS.
I don't see an easy way to fix this as the fundamental approach of `rye` is orthogonal to how NixOS works. `rye` adopts a "no asumption" approach by bundling everything "deterministically". Well, they are doing a single assumption: FHS compliance of the host system.

Maybe an FHS nix shell can work out.
An other alternative would be to operate changes upstream letting the user the freedom of providing its own paths/binaries for `uv`/`python`, but again, this is exactly the contrary of what `rye` is trying to achieve.
