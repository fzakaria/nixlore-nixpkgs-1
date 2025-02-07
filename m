From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.primp: 0.6.5 -> 0.12.0
Date: Fri, 07 Feb 2025 11:00:51 +0000
Message-ID: <379881.c2642596873@nixpkgs.nixlore.dev>
In-Reply-To: <379881@nixpkgs.nixlore.dev>
References: <379881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379881#issuecomment-2642596873
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure seems to be because `rquest` (a dependency of primp) depending on `boring2` with `pq-experimental` feature enabled (see https://github.com/0x676e67/rquest/blob/50614a74a02991124cf0a20ba09de993b79e1223/Cargo.toml#L112).

This feature [requires a patch on boringssl](https://github.com/0x676e67/boring2/blob/4edbff8cade24d5d83cc372c4502b59c5192b5a1/boring-sys/build/config.rs#L94-L96). In theory, if we can successfully apply [the patch](https://github.com/0x676e67/boring2/blob/4edbff8cade24d5d83cc372c4502b59c5192b5a1/boring-sys/patches/boring-pq.patch) on `boringssl` drv and set `env.BORING_BSSL_ASSUME_PATCHED = true;` in primp’s derivation, should fix the build?

I tried overriding `boringssl`, adding the patch from above, but the patch fails. 


Edit: I was only partially right here, see the implementation in https://github.com/NixOS/nixpkgs/pull/379881#issuecomment-2646157373 to see the hack that actually worked.
