From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Wed, 17 Jan 2024 22:12:25 +0000
Message-ID: <278969.c1897073281@nixpkgs.nixlore.dev>
In-Reply-To: <278969@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#issuecomment-1897073281
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if this is what you are asking, but Podman has full CDI support and I don't think it needs nvidia-container-runtime.

Thank you. Yes, this was my question. [Podman](https://github.com/containers/podman/blob/d38ee1364def2a6007430d6c4c61fd7fcc889e91/libpod/container_internal_common.go#L58), [crio](https://github.com/cri-o/cri-o/blob/f243ba712d58d106dea1ba7adf33ed0911a3e563/internal/factory/container/device_linux.go#L12), [containerd](https://github.com/containerd/containerd/blob/aad37698ed90f863d2e34066f6b3342d0ccd5d62/pkg/cri/config/config.go#L396) and [moby](https://github.com/moby/moby/blob/4f9c865eddc09da0c0cb9fe08c76b81b804093f5/daemon/cdi.go#L12) all of them seem to have integration with [container-device-interface](https://github.com/cncf-tags/container-device-interface/tree/2ae6e1ae8452cbbfac0ed66a03198547a9874475/pkg).

I think we can get rid of runtime wrappers. I was only dubious in case this nvidia runtime perform something missing on CDI, as I didn't check exhaustively.
