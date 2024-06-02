From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: skip loading key if we already have it
Date: Sun, 02 Jun 2024 16:30:38 +0000
Message-ID: <316695.c2143924875@nixpkgs.nixlore.dev>
In-Reply-To: <316695@nixpkgs.nixlore.dev>
References: <316695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316695#issuecomment-2143924875
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor indeed, it won't prompt for unencrypted filesystems due to the `ExecCondition` on the unit. This PR is meant to address filesystems that are encrypted, but mounted to multiple mount points. These currently result in a prompt per mount point, when one for the whole filesystem would be enough.

Also, your logs suggest that you're not using systemd stage-1, and I've only touched the systemd stage-1 implementation here.
