From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pkgs/top-level/config.nix: add selinux support
Date: Mon, 07 Apr 2025 14:05:31 +0000
Message-ID: <396168.c2783463970@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168#issuecomment-2783463970
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and repeat for every one of these hardcoded paths we have in there...

I very much disagree with your take on roddhjavs rules. It is very possible to patch FHS-assuming apparmor rules to accept the nix store. I have described some of those approaches in my various posts. I know better than to stop anyone from attempting SELinux, but some patching isn't the issue here. In fact, i do run apparmor myself with some of these patches, and it is reasonable enough to maintain that by myself for userspace apps (systemd hardening for internals is still preferable).

In fact, most of the heavy patching work can be done leveraging roddjav's prebuild script:
- https://git.grimmauld.de/Grimmauld/grimm-nixos-laptop/src/branch/main/hardening/apparmor/apparmor-d-prebuild.patch
- https://git.grimmauld.de/Grimmauld/grimm-nixos-laptop/src/branch/main/hardening/apparmor/apparmor-d-package.nix

The current roddjav rules are indeed broken, but the nix package we have currently does not even *attempt* to patch them (i believe it should), and does not call the upstream build script either (which means the package contains paths not even containing the automatic patching done by upstream to support multiple distros from one project).

The problem is not the rules package: i have talked with roddhjav and they are willing to support nix. No, the problem is currently with apparmor itself: apparmor does not scale well with mass aliasing (parsing gets super slow), which i have reported in https://gitlab.com/apparmor/apparmor/-/issues/460. Once that gets resolved, i see apparmor as a viable solution.

I am missing a bit of backlog, and i do wish everyone working on MACs (be it apparmor or selinux) the best of luck. I just want to emphasize the bad apparmor rules packages we have right now is more an issue on our side currently.
