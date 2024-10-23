From: "florian-sanders-cc" <florian-sanders-cc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth not working on latest nixos-unstable commit
Date: Wed, 23 Oct 2024 07:36:26 +0000
Message-ID: <346443.c2431156851@nixpkgs.nixlore.dev>
In-Reply-To: <346443@nixpkgs.nixlore.dev>
References: <346443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346443#issuecomment-2431156851
X-GitHub-Login: florian-sanders-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been experiencing the same issue for a few days and I think it comes from the last commit that added a patch from VoidLinux:
https://github.com/NixOS/nixpkgs/commit/3052d8e23003c1bb16e5b875ba952079ac34bf54

I found an issue that exactly matches what I'm facing:
https://github.com/void-linux/void-packages/issues/52732

When I try to find devices (using a GUI or CLI, it fails to reconnect to some of devices that were already paired + after 30 secs discoverable devices just vanish and I cannot discover any device until I reboot).

I'm trying to revert back to before the patch was added with an overlay but I have to rebuild so much stuff to do so. I'll post here if it does fix my issue once I finish building.
