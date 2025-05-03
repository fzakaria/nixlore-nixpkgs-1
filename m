From: "Scandiravian" <Scandiravian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Sat, 03 May 2025 08:37:08 +0000
Message-ID: <376176.c2848522105@nixpkgs.nixlore.dev>
In-Reply-To: <376176@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#issuecomment-2848522105
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for your investigations! I only had a quick glance at the source yet and might be misreading, but could it be that it failed to run python in the first place, because it needs to resolve a symlink pointing from the python binary to the nix store but the systemd sandbox didn't have that accessible?
> 
> It seems to resolve symlinks (realpath) while processing oci mount paths in the linked run.py, so a similar thing might happen one sandbox below, so to speak, for trying to run a binary in the nix store inside a "container"?

I think the python binaries in `/usr/bin` should be the actual executables, since the store-path of `pythonEnv` is bound to that path, but there might be some other issues related to Grist's own python library

I got a bit further with the investigation. The gvisor python process starts as it should, but the interaction between the JS code and the python code which is somehow broken

Commands sent from the JS backend to the python process in the sandbox all time out. I'll try to figure out a way to debug this next week
