From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanata: fix enabling kanata using `nixos-rebuild switch`
Date: Sun, 11 Aug 2024 11:50:11 +0000
Message-ID: <331534.c2282732159@nixpkgs.nixlore.dev>
In-Reply-To: <331534@nixpkgs.nixlore.dev>
References: <331534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331534#issuecomment-2282732159
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue this PR fixes may look like a specific one of `services.kanata`, but it is not.

I would say the real issue is that currently `sysinit-reactivation.target` ignores almost all order dependency of `sysinit.target` except `systemd-tmpfiles-setup.service` (or `systemd-tmpfiles-resetup.service`).

I would like to hear ideas of a more general fix instead of doing it case by case like this PR.  That being said, don't let perfect be the enemy of good.  I am going to merge this PR as is in 2 weeks if no reviews are made. If you want to review but do not have time recently, please let me know and I will wait for you.
