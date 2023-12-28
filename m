From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Thu, 28 Dec 2023 18:03:38 +0000
Message-ID: <276662.rc1437813241@nixpkgs.nixlore.dev>
In-Reply-To: <276662.rc1436011716@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.rc1436011716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1437813241
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/blivet-gui/default.nix b/pkgs/tools/misc/blivet-gui/default.nix
> @@ -0,0 +1,62 @@
> +# Notes for using this package outside of NixOS:
> +# 1. --pure cannot be used (as pkexec will be used from the path,
> +#    and we can't use nixpkgs polkit due to lack of setuid bit)
> +# 2. You must prefix the blivet-gui command with "SHELL=/bin/bash"
> +#    (otherwise your system polkit will reject the SHEL Lfrom nixpkgs).

Er, that's exactly what it does (`blivet-gui` runs `blivet-gui-daemon` via `pkexec`). The problem is that `pkexec` looks at `SHELL` and refuses to run anything if it's not in `/etc/shells`. This is going to be the case on non-NixOS.
