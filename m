From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config/sysctl: enable common TOCTOU vulnerability mitigations
Date: Fri, 04 Jul 2025 09:22:52 +0000
Message-ID: <391473.c3035150400@nixpkgs.nixlore.dev>
In-Reply-To: <391473@nixpkgs.nixlore.dev>
References: <391473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391473#issuecomment-3035150400
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just noticed that these sysctls are already being set as part of the systemd defaults: https://github.com/systemd/systemd/blob/main/sysctl.d/50-default.conf#L50

This default configuration file is moved out of the way by the systemd package (cf. <https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/systemd/default.nix#L810>) but then installed by the systemd coredump NixOS module: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd/coredump.nix#L71

This means that these defaults are set if and only if `systemd.coredump.enable` is set.

I would prefer to always set these sysctls, irrespective of the above configuration option.

I believe that defaults of `1` for all of them should be safe, as it is the default for all major Linux distributions. This should cover common TOCTOU vulnerablities involving `/tmp` and `/var/tmp` (which usually are world‐writable sticky directories).

Defaults of `2` for `fs.protected_regular` and `fs.protected_fifos` would cover additional scenarios (group‐writable sticky directories) and might breaks things. Of those sysctls Debian and Ubuntu default `fs.protected_regular` to `2`, which should indicate low risk.

I suggest to run all NixOS tests with this PR applied and see if anything breaks.

`fs.suid_dumpable` is not directly related and I’d prefer not to touch it as part of this PR. Setting it to something other than its default only makes sense in my opinion when running a service like `systemd-coredump` and this is already covered by the respective NixOS module.
