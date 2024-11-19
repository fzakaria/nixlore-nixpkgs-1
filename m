From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zellij: 0.41.1 -> 0.41.2
Date: Tue, 19 Nov 2024 14:21:08 +0000
Message-ID: <357261.c2485852721@nixpkgs.nixlore.dev>
In-Reply-To: <357261@nixpkgs.nixlore.dev>
References: <357261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357261#issuecomment-2485852721
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why did you remove the check that makes sure that curl is not vendored? I added that to make sure that we don't accidentally start using the vendored version again.
> 
> I also think that that's what happens in this PR, I think we need to add the newly added cargo feature to unvendor curl.

I have put it back.
Since last release, [they have introduced a global feature `vendored_curl`](https://github.com/zellij-org/zellij/pull/3766) (enabled by default) to link against the vendored curl.
I have patched `Cargo.toml`  to remove it from the default features.
