From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Sat, 16 Aug 2025 11:59:20 +0000
Message-ID: <417048.c3193620260@nixpkgs.nixlore.dev>
In-Reply-To: <417048@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#issuecomment-3193620260
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-vdp thank you for taking a look at this.

The yarn.lock is generated and kept up to date by the update script [here](https://github.com/NixOS/nixpkgs/pull/417048/files#diff-8fb3e583580ab1d3ff674a8da8d43f4a5763685ba2a216893b87d38d50957ddfR120).

My reasoning for vendoring it was:
- Using the upstream lockfile *without* deleting unneeded major subpackages causes yarn to install and build additional dependencies that aren't needed for the desktop app. Some of these cause errors (e.g. wasm-pack, required only by the onenote-converter subpackage) that would require additional workarounds to fix. (This causes an increase in size of the offlineCache by ~200MB or 36% btw.)
- Using the upstream lockfile and pruning it in postFetch or in another FOD might be an option (and I would prefer that too), but I unfortunately don't know if `yarn install --mode=update-lockfile` is deterministic. I'm assuming it's probably not.
- Edit: deleting the subpackages we don't need and using the upstream lockfile without pruning it causes yarn to error during the build because it wants to update it
