From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-network: run DHCP in the background to increase its resiliency
Date: Sat, 06 Dec 2025 14:47:31 +0000
Message-ID: <307035.c3620505509@nixpkgs.nixlore.dev>
In-Reply-To: <307035@nixpkgs.nixlore.dev>
References: <307035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307035#issuecomment-3620505509
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is `udhcpc` exiting with this change?

Originally I did a pkill to kill all the udhcp processes. But then someone pointed out that was probably overkill. Then I noticed that, as you pointed out, the processes seem to get killed automatically so I just left it out. You are right, this is not the best. I'll add some code to properly remove them and test it out (in postMountCommands as you suggest).
