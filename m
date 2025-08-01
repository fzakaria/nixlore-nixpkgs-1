From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/console: console font overriden by later boot process
Date: Fri, 01 Aug 2025 22:32:21 +0000
Message-ID: <413128.c3145925766@nixpkgs.nixlore.dev>
In-Reply-To: <413128@nixpkgs.nixlore.dev>
References: <413128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413128#issuecomment-3145925766
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> That issue is about the the systemd initrd, though: I'm seeing this issue on the default one.

While the systemd initrd may exacerbate the issue, this is a kernel bug and it happens with either initrd implementation (the problem being that userspace-defined fonts are lost when the GPU driver is loaded, and they must then be reloaded, but there is no signal from the kernel to do it properly afaik). The title of the original issue only covers systemd but the ensuing discussion is agnostic.
