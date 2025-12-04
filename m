From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-network: run DHCP in the background to increase its resiliency
Date: Thu, 04 Dec 2025 22:32:22 +0000
Message-ID: <307035.c3614586823@nixpkgs.nixlore.dev>
In-Reply-To: <307035@nixpkgs.nixlore.dev>
References: <307035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307035#issuecomment-3614586823
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How is `udhcpc` exiting with this change? Is it just relying on the process reaper in `switch_root`? That *might* work but I'm not sure, since `/dev`, `/proc`, `/run`, and `/sys` have all been moved by then. I would think we would want to make sure `udhcpc` is shut down in `postMountCommands` with this change.
