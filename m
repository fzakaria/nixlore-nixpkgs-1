From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot sign in to proton-pass application
Date: Mon, 11 Nov 2024 20:42:55 +0000
Message-ID: <355095.c2468989052@nixpkgs.nixlore.dev>
In-Reply-To: <355095@nixpkgs.nixlore.dev>
References: <355095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355095#issuecomment-2468989052
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Contributor
> 
> If this indeed is the root cause, why is the `overrideAttrs` of the latest version from Proton's website still resulting in the same issue?

Because it is not related to the version of Proton Pass.  The way Electron handles ASAR applications right now is kind of a mess and based on some heuristics which may or may not work on NixOS.  I kind of forced the things with the tray icons (putting there directly inside the ASAR), which worked well but broke the handling of SSL certificates.

The good news is that I managed to solve it, I'll open a PR first thing tomorrow morning, just need to clean a couple of things up.

Again, I am really sorry for the issue, I don't know why I thought it was working well for me before, might be that I wasn't testing the right version after all.
