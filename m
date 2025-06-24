From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs-unlock: respect x-systemd mount options
Date: Tue, 24 Jun 2025 17:42:02 +0000
Message-ID: <419473.r2954761446@nixpkgs.nixlore.dev>
In-Reply-To: <419473@nixpkgs.nixlore.dev>
References: <419473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419473#pullrequestreview-2954761446
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

No. We cannot accept this. `systemd-udev-settle.service` has been deprecated for a long time. It's a problem that our ZFS module uses it. If you need to wait for other devices, add `x-systemd.wants=/dev/foo` or `x-systemd.requires=/dev/foo`. EDIT: I guess those don't help with the unlock service but the same principle applies; add such an ordering to the service, because `udev-settle` is not an acceptable solution.
