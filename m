From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Tue, 16 Jan 2024 10:11:36 +0000
Message-ID: <278969.rc1453208219@nixpkgs.nixlore.dev>
In-Reply-To: <278969.rc1452512821@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev> <278969.rc1452512821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#discussion_r1453208219
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix

I'm assuming `update-ldcache` is useful given we inject libraries from the host on the container with the CDI hooks. We cannot assume the container image will be NixOS: huge chances it won't be.

I think we probably still want the `update-ldcache` hook for all containerized and packaged software we can run from within a NixOS host, that get the CUDA libraries injected from the host.

This hook is a no-op if it cannot find /etc/ld.so.{cache,conf}, which is also fine.
