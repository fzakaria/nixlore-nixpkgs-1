From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia vaapi drivers accessing wrong device
Date: Sun, 14 Jul 2024 18:32:35 +0000
Message-ID: <324553.c2227445364@nixpkgs.nixlore.dev>
In-Reply-To: <324553@nixpkgs.nixlore.dev>
References: <324553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324553#issuecomment-2227445364
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [3962444.339] wl_drm@6.device("/dev/dri/renderD129")

Well that is the issue, wayland is providing the amdgpu drm node and you forced the nvidia libva driver to be used. It makes sense that that doesn't work unless you specifically override wayland and tell it to use the nvidia drm node.

It also makes sense this happens in a PRIME setup, since wayland is probably rendering to the iGPU, so that is the drm node it uses.
