From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: all firefox forks (CVE-2024-9680)
Date: Fri, 11 Oct 2024 19:22:10 +0000
Message-ID: <347960.c2408000040@nixpkgs.nixlore.dev>
In-Reply-To: <347960@nixpkgs.nixlore.dev>
References: <347960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347960#issuecomment-2408000040
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I figured that if firefox can make it then so can its siblings.

The backport for Firefox got merged a bit earlier than those for the other forks, that time was enough to have Firefox included in the last successful Hydra build on 2024-10-10T08:45:02Z that advanced the `nixos-24.05` channel.

> How long is "a while"?

It depends. Channels only get updated when all required checks succeed, so if one of those break it can be days until the next release. You can see historic channel age on [Grafana](https://grafana.nixos.org/d/LhIq8iLWk/channel-updates?orgId=1&refresh=10s):
![image](https://github.com/user-attachments/assets/0e54558c-d85a-4ef4-8f4b-24219f223aa8)

> It's been 2 days since the PRs have been opened. Is >2 days considered a reasonable wait for fixing a critical 0-day that is being exploited in the wild?

I don't like the current situation either. However, the reproducible nature of Nix probably makes this harder than for most other Linux distros. E.g. if a core library like `glibc` gets updated pretty much all packages need to be rebuilt.

I haven't really seen a lot of discussion about this topic. Maybe someone else can point us somewhere?
