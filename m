From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Mon, 29 Jul 2024 12:30:31 +0000
Message-ID: <314998.c2255804812@nixpkgs.nixlore.dev>
In-Reply-To: <314998@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#issuecomment-2255804812
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Agreed. I don't like putting them into all-packages though. I have two ideas:

Why not?  That's how lots of other packages do it.

> 1. Make qemu-user (and qemu-utils) separate packages, get rid of most of the options. Sadly, the separate definitions aren't quite as small as you might think. [Here's](https://github.com/jcaesar/sysflake/blob/42f93893b6bad1d3c39c1b75739e7d30de8be424/pkgs/qemu-user.nix) how that would look.

Yeah I would rather not do this.  Sharing the implementation has a lot of value.

> 2. Put the overrides into a separate file and define `qemu-user = qemu.override (import ../aplications/virtualization/qemu/qemu-user-overrides.nix);` in all-packages.

This would be fine, but it seems weird to have a special way of doing this that only QEMU does, when plenty of other packages just set the options in all-packages.nix…
