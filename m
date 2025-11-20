From: "budimanjojo" <budimanjojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: set `preferLocalBuild = true`
Date: Thu, 20 Nov 2025 05:32:16 +0000
Message-ID: <366991.c3555920886@nixpkgs.nixlore.dev>
In-Reply-To: <366991@nixpkgs.nixlore.dev>
References: <366991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366991#issuecomment-3555920886
X-GitHub-Login: budimanjojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault What does this has to do with `always-allow-substitutes`? Is `man-db` has it's own cache server injected?

@magneticflux- I don't think there's any difference between CI and my local machine except the `nix.conf` and maybe the filesystem? The CI doesn't have any nix.conf file and the Cachix step just add the binary server to the user `nix.conf` (I believe).

`whimpysworld/nothing-but-nix` does this for the `carve` profile that I use:
1. It mount the unused `/mnt/disk{n}.img` that it found to `/dev/loop{n}`.
2. It create a btrfs filesystem to that loop device and mount it to `/nix`.
3. It find unused space in `/` directory, add it to the btrfs `/nix` filesystem to grow the space even more.

I can't remove that step because the provided available space from the hosted runner is not enough to build my configuration, that's why I added that step in the first place.

Also, I build other machines from the workflow too and only one machine is failing, so maybe this is another problem too. I found something similar to this kind of issue: https://github.com/NixOS/nixpkgs/issues/343687 but it's weird that it only fail on CI and not locally and I don't know what package might cause this as there's no useful log in the error.
