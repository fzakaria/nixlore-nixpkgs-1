From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Mon, 04 Dec 2023 20:34:52 +0000
Message-ID: <270537.c1839432833@nixpkgs.nixlore.dev>
In-Reply-To: <270537@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#issuecomment-1839432833
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The function seems to support a _superset_ of `pkgs/by-name` functionality. Using files instead of directories is only supported by function, not `pkgs/by-name`. Same for the recursive sets. Notably the additional checking of `pkgs/by-name` is only implemented in CI. So people could e.g. create `pkgs/by-name/foo/foo.nix` locally, and it works just fine locally, but then CI complains. Comparatively before this PR it just didn't work.

Furthermore, as soon as you have a package set there's the requirement of being able to override it. If you use `lib.makeScope` this gets handled somewhat decently at least for one level, but it's going to get messy for multiple levels. This really needs a lot of thought, and I don't have the capacity for this right now.
