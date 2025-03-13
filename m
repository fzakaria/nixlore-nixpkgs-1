From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_12.digimend
Date: Thu, 13 Mar 2025 17:07:49 +0000
Message-ID: <363873.c2722030751@nixpkgs.nixlore.dev>
In-Reply-To: <363873@nixpkgs.nixlore.dev>
References: <363873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363873#issuecomment-2722030751
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With it disabled, I can build my system without this build failure. It did not break anything for my drawing tablet as far as I can tell. This may be because some of digimend has been moved into the kernel.

Hello, I've contributed to Digimend so I know some things, situation is like this:
It hasn't been maintained for a very long time, and development shifted to being in the kernel a long time ago, afterwards Digimend was basically just a downstream from the kernel drivers which you could install on an older system.
And recently development of new tablet drivers shifted to being eBPF based: https://gitlab.freedesktop.org/libevdev/udev-hid-bpf
Well, this whole situation is described in that blog post above: https://spbnick.github.io/2024/11/03/Letting-go-of-DIGImend.html

TL;DR: There is no reason to use Digimend drivers nowadays, unless you are on an ancient kernel.
They should be deprecated and removed eventually instead.
