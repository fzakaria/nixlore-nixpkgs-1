From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "roc-toolkit: 0.3.0 -> 0.4.0"
Date: Sun, 23 Jun 2024 20:05:53 +0000
Message-ID: <322029.c2185309657@nixpkgs.nixlore.dev>
In-Reply-To: <322029@nixpkgs.nixlore.dev>
References: <322029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322029#issuecomment-2185309657
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No it didn't? How did it break?

Well, just the `roc-toolkit` support.

I get:

```
Jun 23 19:20:56 t580 pipewire[1290783]: 19:20:56.677 [1290783] [err] roc_api: bad configuration: failed to select packet_encoding matching frame_encoding, set roc_sender_config.packet_encoding manually
Jun 23 19:20:56 t580 pipewire[1290783]: 19:20:56.677 [1290783] [err] roc_api: roc_sender_open(): invalid arguments: bad config
Jun 23 19:20:56 t580 pipewire[1290783]: mod.roc-sink: failed to create roc sender: -1
Jun 23 19:20:56 t580 pipewire[1290783]: pw.conf: 0x557f48a800d0: could not load mandatory module "libpipewire-module-roc-sink": Invalid argument
Jun 23 19:20:56 t580 pipewire[1290783]: default: failed to create context: Invalid argument
```

Upstream bug report: https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/4070
