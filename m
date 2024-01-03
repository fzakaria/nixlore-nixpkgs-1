From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jellyfin: add directory options
Date: Wed, 03 Jan 2024 04:16:53 +0000
Message-ID: <277220.c1874829368@nixpkgs.nixlore.dev>
In-Reply-To: <277220@nixpkgs.nixlore.dev>
References: <277220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277220#issuecomment-1874829368
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




> somewhere in this process I've managed to break the service.
> 
> ```
> Jan 03 16:16:44 library (jellyfin)[24592]: jellyfin.service: Changing to the requested working directory failed: Permission denied
> Jan 03 16:16:44 library (jellyfin)[24592]: jellyfin.service: Failed at step CHDIR spawning /nix/store/0d8ji5b45v59n7179pvg8a4ci7044qj7-jellyfin-10.8.13/bin/jellyfin: Permission denied
> ```
> 
> persists when state is removed and is a problem with another user trying to use this PR. this was working before my first push today.

removing the workingDir line moves the issue to some permissions faults with the log directory.
I've attempted to set the permissions to `770` and the umask of the service to `0770` to no avail.

converting to a draft till I can find the issue here, any insight is greatly appreciated.
