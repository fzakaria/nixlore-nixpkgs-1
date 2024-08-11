From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] userborn: init at 0.1.0
Date: Sun, 11 Aug 2024 21:30:35 +0000
Message-ID: <332719.c2282895671@nixpkgs.nixlore.dev>
In-Reply-To: <332719@nixpkgs.nixlore.dev>
References: <332719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332719#issuecomment-2282895671
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I wonder what has happened to that plan since this seems like an alternative to using systemd-homed. Were there any roadblocks that made systemd-homed unfeasible?

It turns out that we cannot use systemd-homed declaratively at all. Using static User Record drop-ins via nss-system also doesn't work because there is no way for manually changing a password and UID/GID re-use is also unsolved this way. That's why I resorted to the last solution which is to write something myself.

> wouldn't it be wised to move the repo to under the NixOS-org?

No, Userborn is a generic Linux tool, not necessarily only for NixOS. NixOS on the critical path also depends on other open source tools that are not in tree. I'm not aware of anyone even advocating that we should keep critical software in tree.
