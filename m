From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Tue, 16 Jan 2024 19:07:28 +0000
Message-ID: <278969.rc1453883444@nixpkgs.nixlore.dev>
In-Reply-To: <278969.rc1452512821@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev> <278969.rc1452512821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#discussion_r1453883444
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix

> `update-ldcache`

There are two tiers of needs: there's what NixOS needs, and there's the fact that the Nixpkgs package is broken. At the bare minimum, we want the NixOS module to work. Ideally, we want the Nixpkgs package to work both in FHS and on NixOS with or without a dedicated module.

For the latter we do need, imo, to patch both libnvidia-container and nvidia-docker-toolkit to skip ldcache if there's a static configuration available (e.g. if we taught it about `@driverLink@` at build time and the directory happens to exist at runtime, although that's rather specific).

For the former it'd be seemingly enough to update the module to deploy `etc."cdi/nvidia.yaml"`

> Also, do you know if we could create a mechanism that generates a CDI spec by calling to nvidia-ctk cdi generate on boot, and writes the result with our modifications on /etc/cdi/nvidia.yaml

I would first consider generating a static `nvidia.yaml`, described in the Nix language?
