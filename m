From: "MartinLoeper" <MartinLoeper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-slim: exec /opt/_slim/bin/slim-sensor: no such file or directory
Date: Fri, 10 Jan 2025 14:10:23 +0000
Message-ID: <371787.c2582796143@nixpkgs.nixlore.dev>
In-Reply-To: <371787@nixpkgs.nixlore.dev>
References: <371787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371787#issuecomment-2582796143
X-GitHub-Login: MartinLoeper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam Hey Mario, could you help me here? I would suggest to add `CGO_ENABLED=0` to [the package](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/do/docker-slim/package.nix#L8) such that we build a slim-sensor binary which can be copied into non-nixos docker containers without the need to modify its elf loader.

Does the current `slim build` command work for you? I wonder how this ever worked.
