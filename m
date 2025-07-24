From: "stupidcomputer" <stupidcomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/users: users.users.root.isNormalUser = true; causes weird eval problem
Date: Thu, 24 Jul 2025 01:57:38 +0000
Message-ID: <424404.c3111697247@nixpkgs.nixlore.dev>
In-Reply-To: <424404@nixpkgs.nixlore.dev>
References: <424404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424404#issuecomment-3111697247
X-GitHub-Login: stupidcomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsjobeki -- I don't think the problem is assigning `defaultUserShell` in both branches; in fact, I think we have to set `shell = cfg.defaultUserShell` in both branches because they both cover multiple semi-overlapping use cases. Consider: if I don't set `shell = cfg.defaultUserShell` in case 1 where we're creating a regular user account, then no regular user accounts will have a shell. This is a problem, but similarly if I don't set `shell = cfg.defaultUserShell` in case 2 then the root account will have no shell, which is also a problem.

Ultimately what needs to happen is some sort of check before evaluation of `isNormalUser` attributes, but that's not tenable with the current structure of the code. Without massive re-engineering of the code (which seems unreasonable for addressing a corner case such as this) I think we're left with manually twiddling `lib.mkOverride` values.

This is an unclean solution, but I'm not sure how else to fix this without introducing that `lib.mkOverride` jank. I'm hoping someone more experienced in matters of architecture than myself will step in and set us straight. If no one does, perhaps I'll submit a PR to instigate such a conversation.
