From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: Enable cgroups delegation
Date: Mon, 16 Sep 2024 20:00:00 +0000
Message-ID: <339310.c2353802300@nixpkgs.nixlore.dev>
In-Reply-To: <339310@nixpkgs.nixlore.dev>
References: <339310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339310#issuecomment-2353802300
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading the systemd source code and oomd man page I need  to slightly correct myself:

> Note that only descendant cgroups are eligible candidates for killing; the unit with its property set to kill is not a candidate (unless one of its ancestors set their property to kill). Also only leaf cgroups and cgroups with memory.oom.group set to 1 are eligible candidates; see OOMPolicy= in [systemd.service(5)](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#).

For Delegate=yes units OOMPolicy defaults to continue instead of kill.

So the end result is oomd and the kernel OOM killer will work as follows:

1. It is always a leaf cgroup that is killed 
2. The unit itself will never get killed (nix-daemon)
3. Only the leaf cgroup is killed ant not the whole cgroup tree (due to OOMPolicy=continue being default when Delegate=yes).

So this configuration is valid and works as expected.
