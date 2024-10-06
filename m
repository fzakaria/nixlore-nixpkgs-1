From: "kidanger" <kidanger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyproj: change data dir priorities
Date: Sun, 06 Oct 2024 09:57:54 +0000
Message-ID: <282139.c2395374351@nixpkgs.nixlore.dev>
In-Reply-To: <282139@nixpkgs.nixlore.dev>
References: <282139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282139#issuecomment-2395374351
X-GitHub-Login: kidanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the maintainer, `PROJ_DATA` is not meant to be used to change pyproj behavior like that.

I guess one can always override the pyproj derivation to achieve ones goal (like bundling different datum grids), and don't play with `PROJ_DATA` at runtime.

Otherwise, maybe instead of swapping the priorities as I initially proposed in this PR, we can question whether the [current patch in nixpkgs](https://github.com/NixOS/nixpkgs/blob/7632ac7cac7a5a8daf869e62861dcd0c9da57dc6/pkgs/development/python-modules/pyproj/001.proj.patch) is ok or not. Maybe instead of hard-setting the `internal_datadir` variable, we could change [the fallback that looks for the proj binary](https://github.com/pyproj4/pyproj/blob/c583570614ee5071f8d9e52f517faf26dcd9c1ce/pyproj/datadir.py#L105) to the nix store path.

In any case, I don't know if all this is useful for anyone else, it might just be a misunderstanding of pyproj on my part. If that's the case we can close the PR.
