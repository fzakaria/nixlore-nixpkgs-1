From: "garry-cairns" <garry-cairns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/emacs.service: Emacs daemon fails to start after latest update
Date: Thu, 01 May 2025 09:27:57 +0000
Message-ID: <403245.c2844477160@nixpkgs.nixlore.dev>
In-Reply-To: <403245@nixpkgs.nixlore.dev>
References: <403245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403245#issuecomment-2844477160
X-GitHub-Login: garry-cairns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I've found and resolved the issue and will close.~

~undo-tree was being installed by emacs in my init.el. Making it part of my emacs.nix instead resolved the issue.~

Sadly this was premature. After I forgot to plug in my laptop I had an unexpected restart later in the day and the problem is back! undo-tree is now working fully in per the logs but still the daemon is failing to start.

systemd log inspection suggests another emacs daemon is running. Finding and killing this works around the problem and the next systemd restart seems to succeed.
