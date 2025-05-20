From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox: failed to load libGL.so.1: VERR_FILE_NOT_FOUND
Date: Tue, 20 May 2025 04:32:42 +0000
Message-ID: <382233.c2892907945@nixpkgs.nixlore.dev>
In-Reply-To: <382233@nixpkgs.nixlore.dev>
References: <382233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382233#issuecomment-2892907945
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so the segfault is actually a known off-by-one error in 7.1.6 that got fixed upstream in 7.1.8. (released on Apr 2025, see [1](https://gitlab.archlinux.org/archlinux/packaging/packages/virtualbox/-/issues/10), [2](https://github.com/sergiomb2/VirtualBox/commit/8a9039b1b2b45b2ad1df2bc7bc0a3522bb063e18)). 7.1.8 made it into nixpkgs [already](https://github.com/NixOS/nixpkgs/pull/400278) (also backported to 24.11). I updated my local NixOS to the latest `nixos-24.11` version (or `unstable`) and compiled with the fix from [above](https://github.com/NixOS/nixpkgs/issues/382233#issuecomment-2888150127) again. I still had issues with the `glxgears` but was able to launch `sway` by hand from the command line.
