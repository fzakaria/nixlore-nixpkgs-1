From: "pkpbynum" <pkpbynum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: use nix coredns package by default
Date: Wed, 08 Oct 2025 16:14:20 +0000
Message-ID: <424296.c3382292424@nixpkgs.nixlore.dev>
In-Reply-To: <424296@nixpkgs.nixlore.dev>
References: <424296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424296#issuecomment-3382292424
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1. It looks like the current image pulled from Docker Hub is amd64 and not multi-arch--so from my local testing on `aarch64-linux` the k8s module + coredns appears broken. Is that possible or am I doing something wrong? I just have `services.kubernetes.addons.dns.enable = true` and the kubelet ExecStartPre is failing with `ctr: image might be filtered out`. edit: just found [nixos/services.kubernetes.addons.dns: Pulls amd64 image on aarch64/arm64](https://github.com/NixOS/nixpkgs/issues/398895) -- hopefully this PR also resolves
