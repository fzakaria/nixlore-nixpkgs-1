From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql/citus: fix syscall filter and add test
Date: Tue, 11 Feb 2025 16:10:25 +0000
Message-ID: <379769.rc1951144553@nixpkgs.nixlore.dev>
In-Reply-To: <379769.rc1947157069@nixpkgs.nixlore.dev>
References: <379769@nixpkgs.nixlore.dev> <379769.rc1947157069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379769#discussion_r1951144553
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/citus.nix b/nixos/tests/postgresql/citus.nix

> It seems like extensions could easily hit a blocked syscall after an update and this was difficult to debug for me because there were no logs

Aren't these logged to the kernel log?
I don't recall where exactly, but I'm pretty sure it's written somewhere - for syscalls at least.

> I wonder if the hardening should be made more configurable in the module

See https://github.com/NixOS/nixpkgs/pull/344925#issuecomment-2440100852 for my rationale on why it's implemented the way it currently is.

> So, in #355010 we didn't add a whole new test on purpose - because this won't scale for many extensions. We can't add a new VM test for each of them. But I think we also can't test them together, otherwise the granted exceptions here might overlay each other.

Agreed. For the time being, my suggestion would be to add VM tests when the need arises (i.e. when we have to adjust the hardening for instance).
