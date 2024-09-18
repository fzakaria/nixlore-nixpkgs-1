From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Wed, 18 Sep 2024 11:59:44 +0000
Message-ID: <341596.c2358274879@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#issuecomment-2358274879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if there are any guarantees, but if the LTS kernel was updated prior to zfs supporting it then your configuration would fail at eval time.

We could avoid that by going back to what we had before with one catch: instead of naming it `latestCompatibleLinuxPackages` we name it `compatibleLinuxPackages` which points by default to linuxPackages but in case that would be bumped without being compatible with the current zfs version we could temporarily roll back to an older kernel without users having to manually adjust their kernel version and then maybe forgetting that they can go off the older kernel again.
