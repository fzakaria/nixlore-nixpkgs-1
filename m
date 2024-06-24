From: "dghubble" <dghubble@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow setting a name for Azure VHD images
Date: Mon, 24 Jun 2024 03:48:55 +0000
Message-ID: <321813.c2185530761@nixpkgs.nixlore.dev>
In-Reply-To: <321813@nixpkgs.nixlore.dev>
References: <321813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321813#issuecomment-2185530761
X-GitHub-Login: dghubble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation is that on most platforms (aws, google cloud, hyperv, linode, virtualbox, vmware, lcx, brightbox), image names include the nixos.label and host platform (e.g. `nixos-amazon-image-24.05.20240615.752c634-x86_64-linux.vhd`). It's useful to see that label info (release, date, hash, and platform) at a glace, especially when you're producing images regularly. 

Today, Azure images are just hardcoded to `disk.vhd` unlike others and they don't include label info in nix-support either. So you have to find that info some other way or write your own module for doing the builds. And at that point I figure I might as well contribute this and add an option to align it with other platforms.
