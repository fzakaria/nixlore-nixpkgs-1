From: "leoperegrino" <leoperegrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Mon, 09 Sep 2024 18:06:42 +0000
Message-ID: <322400.c2338769929@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2338769929
X-GitHub-Login: leoperegrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ereslibre 
I did put the video driver configuration so I don't think that was the issue. But your comment made me realize one thing that could be the cause. Since I'm deploying this flake in a headless machine, which I access only through ssh, I had `services.xserver.enabled = false;`. I assumed that xserver would only be needed if had GUI/DEs.

Looking at [nixpkgs](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/services/x11/xserver.nix#L641-L654) I see that the drivers are only inserted if xserver is enabled, which should result in missing drivers.

Should one enable xserver in this case even without GUI applications? If the xserver is only needed to insert the drivers, I guess `hardware.nvidia-container-toolkit` should insert by itself.

I'm not sure why using unstable with `hardware.graphics` worked, though.
