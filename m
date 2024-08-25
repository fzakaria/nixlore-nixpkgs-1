From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Sun, 25 Aug 2024 23:24:42 +0000
Message-ID: <337345.c2309037683@nixpkgs.nixlore.dev>
In-Reply-To: <337345@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#issuecomment-2309037683
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the value here when pipewire is both the present and future of linux audio and emulates alsa very well?

Ok, first of all, ALSA is made of two parts: a kernel driver and userspace library (alsa-lib). 
The kernel part is not going anywhere and AFAIK is the only way to interact with the hardware. What pipewire and pulseaudio try to replace is alsa-lib, by implementing the same API.

With ALSA you can avoid running yet another daemon to do the very basic thing that is emitting sounds. Programs directly talk to the kernel and each other (for software mixing). One less layer, less complexity, probably lower latency as less processing is performed. The ALSA project is also very mature unlike pipewire.

Finally, https://github.com/NixOS/nixpkgs/commit/3eeff54780a1a8c73c82ca51987962b62bd4219e is gratuitiously breaking compatibility. I think this module provides some useful features while requiring little to no maintenance, so why remove it?
