From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion after 19a4941 ("nixos/resolvconf: add a resolvconf group")
Date: Sat, 22 Feb 2025 19:46:27 +0000
Message-ID: <353225.c2676368524@nixpkgs.nixlore.dev>
In-Reply-To: <353225@nixpkgs.nixlore.dev>
References: <353225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353225#issuecomment-2676368524
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this myself implementing something quite different.

I think I figured out why this is happening: With the 19a4941 change, anything that is predicated on users.groups to build an attribute in environment.etc will cause infinite recursion. This is because [resolvconf.enable default value](https://github.com/NixOS/nixpkgs/blob/a94b69f936bba144ed402206728a002028f8c52f/nixos/modules/config/resolvconf.nix#L73) is `!(config.environment.etc ? "resolv.conf")` and the creation of users.groups.resolvconf [is wrapped](https://github.com/NixOS/nixpkgs/blob/a94b69f936bba144ed402206728a002028f8c52f/nixos/modules/config/resolvconf.nix#L174) in a lib.mkIf cfg.enable. As such, if any dependency is made in a module between environment.etc.<name> and users.groups, you will encounter infinite recursion.

[In my case](https://github.com/m1cr0man/nixpkgs/commit/a0221371ec9bdabe95dcd8b85769e1134a518e43), I am trying to write /etc/logrotate.conf. From the trace, I see that [the systemd module has references](https://github.com/NixOS/nixpkgs/blob/a94b69f936bba144ed402206728a002028f8c52f/nixos/modules/system/boot/systemd.nix#L689) to config.users.groups in the predefined logrotate.conf.

The loop needs to be broken in the resolvconf module. I'm not sure what the best approach would be, but personally I think making the reslovconf group unconditionally (by moving that definition out of the lib.mkIf cfg.enable) would be the easiest option. That, or the default for resolvconf.enable needs to be changed to not depend on environment.etc.

I also posted this on [the Matrix channel](https://matrix.to/#/!CTCrFzsBPYmDLmrja4:0upti.me/$RcXtFoWGaXE4fCiK-VDk21cRqQ8b98is1uT7Iy6wnNo?via=nixos.org).
