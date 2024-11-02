From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release{,-combined}: drop the VirtualBox OVA
Date: Sat, 02 Nov 2024 16:27:20 +0000
Message-ID: <352603.c2453039718@nixpkgs.nixlore.dev>
In-Reply-To: <352603@nixpkgs.nixlore.dev>
References: <352603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352603#issuecomment-2453039718
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After discussion with @blitz, I’ve updated this PR to drop the OVA from the channel entirely, in line with the recent direction of trying to move toward building fewer images in the release channels in general, as it is explicitly marked on the website as only being suitable for demo purposes, does not really add meaningful value in that role over the standard ISO that most users will download, and takes up 2½ gigabytes of cache space whenever the installer changes that can be better spent on other things. I’ve left `nixos/modules/installer/virtualbox-demo.nix` around in case anyone wants to build their own, though it could probably be dropped as well since I imagine it is somewhat likely to bitrot.

Hopefully we can move forward with this given the VirtualBox maintainer sign‐off and help reduce image‐related cache size bloat. The channel scripts PR will need merging and deploying before this one; if they’re merged I will prepare a PR for the website to remove the OVA link for 24.11.
