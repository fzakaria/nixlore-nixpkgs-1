From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: purge minor versions, add autoupdate, and fix audio
Date: Sun, 06 Apr 2025 10:04:55 +0000
Message-ID: <356659.c2781342365@nixpkgs.nixlore.dev>
In-Reply-To: <356659@nixpkgs.nixlore.dev>
References: <356659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356659#issuecomment-2781342365
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Autoupdate actually works now for this package set. I've tried a new strategy for this one that marks certain attributes as "expensive" (notably, output hashes and GH API queries) and recomputes them only if there's not a value for them in the previous lockfile.

I'm hoping to eventually adopt this strategy for other multi-version package sets like androidenv, since Google's repositories provide conflicting metadata that we may be able to resolve with some one-time expensive operations on the auto updater.
