From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: migrate to the new rust fetcher
Date: Sat, 16 Nov 2024 20:53:33 +0000
Message-ID: <356385.c2480807298@nixpkgs.nixlore.dev>
In-Reply-To: <356385@nixpkgs.nixlore.dev>
References: <356385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356385#issuecomment-2480807298
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, did some searching and it looks like cargo's own git fetcher respects a setting that would make certain git deps not fetch their submodules:
https://github.com/rust-lang/cargo/pull/10717

I don't think we should bother to respect that. The more files we fetch, the less likely it is that the current implementation can't handle some edge case.
