From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple libXNVCtrl in system after update
Date: Wed, 12 Jun 2024 20:09:09 +0000
Message-ID: <319167.c2163814349@nixpkgs.nixlore.dev>
In-Reply-To: <319167@nixpkgs.nixlore.dev>
References: <319167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319167#issuecomment-2163814349
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect thats the `32-bit` version of mangohud, since the newer drivers don't support it anymore.

https://github.com/NixOS/nixpkgs/blob/9d0b1700fbb4bffea4ed4f30706113f6f17ce19a/pkgs/os-specific/linux/nvidia-x11/default.nix#L33

I'm actually wondering why `nvidia-settings` depends on the driver at all, since it goes through `libXNVCtrl` and `libnvidia-ml` for its functionality. And it should be fine to compile `libXNVCtrl` as 32-bit even for newer drivers.
