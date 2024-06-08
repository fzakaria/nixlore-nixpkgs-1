From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-x11: minor cleanups, don't require gtk2 input when it is disabled
Date: Sat, 08 Jun 2024 11:42:30 +0000
Message-ID: <317187.c2156001250@nixpkgs.nixlore.dev>
In-Reply-To: <317187@nixpkgs.nixlore.dev>
References: <317187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317187#issuecomment-2156001250
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [6f193b0](https://github.com/NixOS/nixpkgs/commit/6f193b016287f7cef2f448583888edc081012243)
> 
> Is `libXNVCtrl` MIT licensed actually (according to [this](https://github.com/NVIDIA/nvidia-settings/commit/edcf9edad9f52f9b10e63d4480bbe88b22dde884) and [this](https://metadata.ftp-master.debian.org/changelogs//main/libx/libxnvctrl/libxnvctrl_535.171.04-1_copyright))? I landed #316744 a few days ago and this PR marks `libXNVCtrl` as `unfreeRedistributable`, disabling the build [on hydra](https://hydra.nixos.org/job/nixpkgs/trunk/xfce.xfce4-sensors-plugin.x86_64-linux).

I believe you might be correct.

`nvidia-settings` is another case because although it is licensed as GPL2 license it also includes `nvml.h`, which is licensed as part of the cuda developer license.
