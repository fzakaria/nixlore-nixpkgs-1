From: "kidanger" <kidanger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyproj: change data dir priorities
Date: Tue, 23 Jan 2024 17:54:46 +0000
Message-ID: <282139.c1906613098@nixpkgs.nixlore.dev>
In-Reply-To: <282139@nixpkgs.nixlore.dev>
References: <282139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282139#issuecomment-1906613098
X-GitHub-Login: kidanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about setting multiple paths like this `PROJ_DATA=${proj}/share/proj:<PATH2>:<PATH3>` ? Can this solve your problem ?

The issue is that the env variable is not even considered by pyproj, since it priorities `internal_datadir` over `proj_lib_dirs`/PROJ_DATA.

For a non-nix build of pyproj, the folder referenced by `internal_datadir` may not exist depending on how it was installed, in which case the user can use PROJ_DATA. For a nix build, this folder always exist, hence this PR.
