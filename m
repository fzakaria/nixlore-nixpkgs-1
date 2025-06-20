From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: passthru outputBin as `bin`
Date: Fri, 20 Jun 2025 20:25:49 +0000
Message-ID: <418439.c2992699965@nixpkgs.nixlore.dev>
In-Reply-To: <418439@nixpkgs.nixlore.dev>
References: <418439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418439#issuecomment-2992699965
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frankly the whole concept of having executables in `dev` seems rather bad to me, having thought about it some more. Maybe we should take a step back?

- Build-time config utilities should be split into data + tool; same architecture as `pkg-config`. Otherwise cross is needlessly complicated, due to the build platform being baked into the derivation outputs (instead of just the host platform, as is natural)
- Examples and utilities have no business being part of a library `dev` output. They can be dropped or, if they're useful, packaged separately or in a proper `bin` output.

What did I miss here?
