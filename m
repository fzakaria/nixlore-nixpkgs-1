From: "chermnyx" <chermnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Autologin broken with Plasma6 on Nvidia
Date: Wed, 01 May 2024 11:37:50 +0000
Message-ID: <295218.c2088324356@nixpkgs.nixlore.dev>
In-Reply-To: <295218@nixpkgs.nixlore.dev>
References: <295218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295218#issuecomment-2088324356
X-GitHub-Login: chermnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try the following as a workaround:
```nix
boot.initrd.kernelModules = [
  "nvidia"
  "nvidia_modeset"
  "nvidia_uvm"
  "nvidia_drm"
];
```
