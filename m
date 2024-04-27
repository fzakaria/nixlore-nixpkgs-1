From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sat, 27 Apr 2024 07:48:44 +0000
Message-ID: <290715.c2080404772@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2080404772
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I definitely feel like using a versioned function makes way more sense, given how often pnpm updates its lockfile format (writing a Rust program for it like fetchNpmDeps would prove to be quite cumbersome, I imagine) — plus, not all projects immediately update to the latest lockfile version anyway :) We can just remove old versions if all pnpm versions that use it go EOL so having too many (largely) duplicate functions shouldn't be *that* bad
