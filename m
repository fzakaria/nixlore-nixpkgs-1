From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wyoming.faster-whisper NixOS Module CUDA acceleration not working.
Date: Mon, 30 Oct 2023 17:58:13 +0000
Message-ID: <264209.c1785766201@nixpkgs.nixlore.dev>
In-Reply-To: <264209@nixpkgs.nixlore.dev>
References: <264209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264209#issuecomment-1785766201
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wow, thank you! I assume I still need cudatoolkit in my systemPackages, right

No, `cudatoolkit` is the old version of `cudaPackages.*`, and you don't need it in `environment.systemPackages`

> Do I just swap linuxPackages.nvidia_x11 for config.hardware.opengl.package.nvidia_x11 in the exact same spot?

Yes, except it's just `config.hardware.opengl.package`, without `nvidia_x11` at the end. This refers to "whatever graphics driver is in use". But also you can just remove this if you use `hardware.opengl.enable = true` and `services.xserver.enable = true` (both options are badly named, they're not really specific to neither of opengl or x11)
