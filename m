From: "bphenriques" <bphenriques@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_2_2: 2.2.5 -> 2.2.6
Date: Fri, 06 Sep 2024 07:12:46 +0000
Message-ID: <339696.c2333399850@nixpkgs.nixlore.dev>
In-Reply-To: <339696@nixpkgs.nixlore.dev>
References: <339696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339696#issuecomment-2333399850
X-GitHub-Login: bphenriques
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I personally recommend pinning to a specific kernel release line, e.g. `linuxPackages_6_6`. Using `zfs.latestCompatibleLinuxPackages` can expose you to downgrades, which I consider harmful, due to misalignment between the zfs project and kernel.
> 
> For example, imagine 6.6 is the LTS and 6.9 is the latest kernel. When 6.10 is released, the kernel team will drop 6.9 as it is no longer patched upstream. If zfs is not compatible (it's not) on day one of the release, latestCompatibleLinuxPackages will now resolve to 6.6, forcing a downgrade.
> 
> In this scenario I'd pin to `linuxPackages_6_9`. This will force a failure during eval if a kernel you're using is out of support and allow you to make the decision at that time. If a downgrade is acceptable, for something like the kernel I'd suggest to make it explicit.

thank you, I hadn't thought on that. Will apply your suggestion.
