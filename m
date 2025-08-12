From: "kescherCode" <kescherCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Drop kbrequest.target symlink
Date: Tue, 12 Aug 2025 20:53:28 +0000
Message-ID: <419015.rc2271204254@nixpkgs.nixlore.dev>
In-Reply-To: <419015.rc2271155429@nixpkgs.nixlore.dev>
References: <419015@nixpkgs.nixlore.dev> <419015.rc2271155429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419015#discussion_r2271204254
X-GitHub-Login: kescherCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -209,3 +209,5 @@
>  - The `nettools` package (ifconfig, arp, mii-tool, netstat, route) is not installed by default anymore. The suite is unmaintained and users should migrate to `iproute2` and `ethtool` instead.
>  
>  - `sparkleshare` has been removed as it no longer builds and has been abandoned upstream.
> +
> +- The systemd target `kbrequest.target` is now unset by default, instead of being forcibly symlinked to `rescue.target`. In case you were relying on this behavior (Alt + ArrowUp on the tty causing the current target to be changed to `rescue.target`), you can restore it by setting `systemd.targets.rescue.aliases = [ "kbrequest.target" ];` or `systemd.targets.kbrequest.wants = [ "rescue.target" ];` in your configuration.

Moved to "Backwards incompatibilities", suggested change applied.
