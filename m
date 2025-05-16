From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security: init lsm option
Date: Fri, 16 May 2025 22:05:23 +0000
Message-ID: <395855.c2887752046@nixpkgs.nixlore.dev>
In-Reply-To: <395855@nixpkgs.nixlore.dev>
References: <395855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395855#issuecomment-2887752046
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the security thing, we could set the defaults to have `landlock`, `yama`, `selinux`, and `bpf`.

I am afraid this won't scale well - First, this default would need to be kept in sync with whatever our kernels support (which might even depend on kernel version!), and second the apparmor module would need to strictly add to that list, never override it. Just setting an option default would break here.

With `selinux` we have a module to which we can add it, but the other three should "just work"
