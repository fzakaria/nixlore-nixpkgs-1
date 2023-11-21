From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clamav: use StateDirectory to ensure creation
Date: Tue, 21 Nov 2023 08:10:41 +0000
Message-ID: <268506.c1820423449@nixpkgs.nixlore.dev>
In-Reply-To: <268506@nixpkgs.nixlore.dev>
References: <268506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268506#issuecomment-1820423449
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading the arch linux documentation https://wiki.archlinux.org/title/ClamAV, here is the tldr of what I learned.
- the clamav daemon is not supposed to run as root.
- The normal database of viruses is not enough, that is unfortunate.
- The scanning is supposed to be done by the user, and the thing doing the scanning needs to have the permissions and pass those with a file descriptor to the daemon.

I'm now more confident in this change.
