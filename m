From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Fri, 13 Sep 2024 15:03:38 +0000
Message-ID: <341596.r2303383585@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#pullrequestreview-2303383585
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should not land this change - the root of kernel downgrades comes moreso from our _aggressive_ removal of kernel releases as they drop out of support, while tools like ZFS lag slightly behind. Keeping those releases until ZFS catches up would likely be a better outcome for most people.

If you need a "more recent than LTS, but still ZFS compatible" kernel, this is the best option we have (and most people don't need the _bleeding_ edge for core device support - if they do, they should be managing this themselves, but those folks shouldn't make managing versions harder for everyone else). We probably do need better documentation for it though.
