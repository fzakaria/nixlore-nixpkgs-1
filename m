From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Fri, 13 Sep 2024 15:31:13 +0000
Message-ID: <341596.c2349230924@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#issuecomment-2349230924
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZFS 2.1.x is still supported and packaged, and the latest compatible Kernel version specified by upstream is 6.7, which went EOL in April. I don’t think it’s reasonable to keep an EOL Kernel in Nixpkgs for such a long time—but that’s ultimately up to the Nixpkgs Kernel maintainers, not us ZFS maintainers. If it isn’t kept around so long as necessary for ZFS, at some point `latestCompatibleLinuxPackages` would be subject to downgrade.

Upstream ZFS has explicitly stated they have no intention of aligning their releases with Kernel releases, and so ZFS will inevitably almost always lag behind. As indicated before, the “LTS” ZFS version (currently 2.1.x) often does not get Kernel compatibility backports, and so will often be stuck having an EOL latest Kernel version.

IMO, anyone running ZFS on a non-LTS Kernel should have a specific reason to do so and understand the support implications and thus be okay with managing the version themselves.
