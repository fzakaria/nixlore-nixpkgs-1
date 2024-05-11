From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Sat, 11 May 2024 13:59:41 +0000
Message-ID: <310343.r2051208850@nixpkgs.nixlore.dev>
In-Reply-To: <310343@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#pullrequestreview-2051208850
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pinging me, I didn't receive a notification before. 

The basic idea looks good to me - getting plugin support in nix would be great.

I think the approach taken here with patching `findPrimaryApplicationRootDir` might cause us trouble in the future though, if it's ever used for other purposes than loading extensions upstream.

I think it'd be preferable to only add a new directory to the rootdirs in `findDefaultApplicationRootDirs`, without touching the primary root dir. This also has the added benefit of making the symlink farm much smaller.
