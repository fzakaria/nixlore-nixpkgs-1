From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/systemd: remove support for legacy cgroup hierachy
Date: Wed, 31 Jul 2024 12:37:54 +0000
Message-ID: <331248.rc1698438388@nixpkgs.nixlore.dev>
In-Reply-To: <331248.rc1698411311@nixpkgs.nixlore.dev>
References: <331248@nixpkgs.nixlore.dev> <331248.rc1698411311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331248#discussion_r1698438388
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ananicy.nix b/nixos/modules/services/misc/ananicy.nix
> @@ -116,7 +116,6 @@ in
>        } // (if ((lib.getName cfg.package) == (lib.getName pkgs.ananicy-cpp)) then {
>          # https://gitlab.com/ananicy-cpp/ananicy-cpp/-/blob/master/src/config.cpp#L12
>          loglevel = mkOD "warn"; # default is info but its spammy
> -        cgroup_realtime_workaround = mkOD config.systemd.enableUnifiedCgroupHierarchy;

The default is true: https://gitlab.com/ananicy-cpp/ananicy-cpp/-/blob/master/src/config.cpp#L22
