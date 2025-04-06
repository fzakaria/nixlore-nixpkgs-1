From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: remove useXWayland option
Date: Sun, 06 Apr 2025 13:07:03 +0000
Message-ID: <395817.c2781415097@nixpkgs.nixlore.dev>
In-Reply-To: <395817@nixpkgs.nixlore.dev>
References: <395817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395817#issuecomment-2781415097
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would argue that we prefer adding the dependencies (runtime or build time) to the package drv, if we can, instead of relying on the user environment, where the dependencies even might not be present, which could lead to crashes.

`Nix` package manager and `Nixpkgs` are not only used on NixOS but also on other distributions. If say, for example, someone wants to install Cosmic from Nixpkgs on Debian (not an unlikely event IIRC, as in the past some users choose to install bleeding edge software like Hyprland through Nix, as they were not available through their distro's repos).

My suggestion would be initing a `cosmic-comp-unwrapped` and use that instead here, leave a comment on why `cosmic-comp` (wrapped) is not used in the NixOS module.
