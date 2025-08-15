From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: Fix race condition with AMD GPU driver on boot
Date: Fri, 15 Aug 2025 20:46:39 +0000
Message-ID: <422355.c3192709702@nixpkgs.nixlore.dev>
In-Reply-To: <422355@nixpkgs.nixlore.dev>
References: <422355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422355#issuecomment-3192709702
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to elaborate a little bit:

- The reason `systemd-modules-closure.service` is already a dependency is because all service units depend on `sysinit.target` unless they set `DefaultDependencies=false`. And `systemd-modules-closure.service` is ordered before `sysinit.target`.
- A per-GPU solution is to put the necessary driver in `boot.kernelModules`, because that ensures `systemd-modules-load.service` will load that driver before `sysinit.target`.
- Ideally, the upstream software would gracefully handle GPU drivers being lazily loaded by udev as devices are discovered.
