From: "willifan" <willifan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [bug] `protonmail-desktop`: segfault on open
Date: Sat, 11 Jan 2025 10:59:25 +0000
Message-ID: <365156.c2585203352@nixpkgs.nixlore.dev>
In-Reply-To: <365156@nixpkgs.nixlore.dev>
References: <365156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365156#issuecomment-2585203352
X-GitHub-Login: willifan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just randomly tried things out, I started protonmail through xWayland with `XDG_SESSION_TYPE=x11 proton-mail`.

Then I closed it and wanted to try what the verbose logs would output so I ran `proton-mail --enable-logging --v=1` and this just worked, protonmail runs wayland native like this without a segfault.

Even after a reboot it still works without even having to start it in xWayland first. Seems to me like this is some issue with local files protonmail creates or uses, it seems weird that that is tied to the windowing system though.

Id be interested to see how it would behave on a fresh system where previous versions of protonmail were not installed
