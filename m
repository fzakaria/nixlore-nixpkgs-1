From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vm build via linux-builder vm sometimes fails on macOS when copying files to nix-store-image
Date: Tue, 05 Mar 2024 17:08:52 +0000
Message-ID: <292737.c1979246359@nixpkgs.nixlore.dev>
In-Reply-To: <292737@nixpkgs.nixlore.dev>
References: <292737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292737#issuecomment-1979246359
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the inode computation was only added for the purpose of reserving space in the block device. Not reserving them in the file system seems like an oversight, not something intentional.
I'm inclined to just go ahead with `-N`.
