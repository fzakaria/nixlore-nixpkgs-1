From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Fri, 21 Feb 2025 23:39:15 +0000
Message-ID: <380683.c2675824435@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2675824435
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the setup hook should be cross-platform, and I’m not aware of a way you’d be able to avoid making a copy of it for the non-Linux case, so I’m happy to see the change here.
Rebuilding everything is the cost of updating setup hooks used by `stdenv` — in cases where the change doesn’t impact the contents of the output (like for Linux), content-addressed derivations should be able to prevent further rebuilds, but we’re not there yet :)
