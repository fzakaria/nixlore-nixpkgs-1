From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enableNg causes git warning with sudo nixos-rebuild switch as root
Date: Sun, 07 Jul 2024 22:09:51 +0000
Message-ID: <325154.c2212592634@nixpkgs.nixlore.dev>
In-Reply-To: <325154@nixpkgs.nixlore.dev>
References: <325154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325154#issuecomment-2212592634
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess first thought is that the switch-to-configuration program, regardless of if you're using the new implementation or not, is only responsible for the last parts of the output above. The git errors look like errors happening during the build of your config's `config.system.build.toplevel`. I can't see anything here that would cause a difference based on switch-to-configuration implementation. 

All I can say is I've definitely not gotten these warnings with the perl script and got the warnings as soon as I switched (https://github.com/stephen-huan/nixos-config/commit/12ae15d21e460e2fb2b6532c03964b236697e5d2) ~a month ago.

> Have you tried using the `--use-remote-sudo` when calling nixos-rebuild instead of calling with sudo?

`nixos-rebuild switch --use-remote-sudo` works, `sudo nixos-rebuild switch --use-remote-sudo` works, and `sudo sudo nixos-rebuild switch --use-remote-sudo` gives the warnings again.

To be clear, I'm not looking for a workaround---I can just not run `nixos-rebuild` with two `sudo`'s, and even if I do, the update still happens successfully anyways. I just figured I might as well report an inconsistency I was observing.

Thanks for the pointers. I'll see if I can track the error down to something more concrete, and update this issue if I do.
