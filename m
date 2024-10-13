From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire-pulse.service does not activate from its socket
Date: Sun, 13 Oct 2024 16:39:52 +0000
Message-ID: <348155.c2409044622@nixpkgs.nixlore.dev>
In-Reply-To: <348155@nixpkgs.nixlore.dev>
References: <348155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348155#issuecomment-2409044622
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah good catch, it's created after `pipewire-pulse.service` is started. My guess is that QEMU seemingly expects that this already exists before it's run, and I guess by proxy that means QEMU expects "pulse" to be active ahead-of-time. This could actually also just be a bad assumption from upstream on the activation of the pulse compat service.

This was never an issue in an older environment since something else activated it, but in the new environment it's causing issues since nothing activates it, and QEMU has no logic to formally attempt to start it either.

https://github.com/qemu/qemu/blob/7e3b6d8063f245d27eecce5aabe624b5785f2a77/audio/paaudio.c#L840: It attempts a read before connecting? I can't tell if I'm reading this correctly.
