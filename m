From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clickhouse: 23.3.13.6 -> 23.10.3.5
Date: Wed, 15 Nov 2023 14:30:31 +0000
Message-ID: <267033.c1812637068@nixpkgs.nixlore.dev>
In-Reply-To: <267033@nixpkgs.nixlore.dev>
References: <267033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267033#issuecomment-1812637068
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess the only thing left to sort out now is what to do with the broken `x86_64-darwin` build (which is not broken in current nixpkgs)

If I do `nix build 'github:NixOS/nixpkgs?ref=pull/267033/head#legacyPackages.x86_64-darwin.clickhouse'`, it builds for me. It also builds when I cherry-pick this PR onto staging-next. I don’t know why that build is failing, especially where it is in that log. It looks like the kind of weird failure that happens due to mixing SDK versions, but I ClickHouse isn’t using any frameworks (just the newer SDK version).
