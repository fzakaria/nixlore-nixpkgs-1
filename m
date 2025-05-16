From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security: init lsm option
Date: Fri, 16 May 2025 22:18:05 +0000
Message-ID: <395855.c2887767138@nixpkgs.nixlore.dev>
In-Reply-To: <395855@nixpkgs.nixlore.dev>
References: <395855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395855#issuecomment-2887767138
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First, this default would need to be kept in sync with whatever our kernels support

I don't think this is that big of a problem since I don't think LSM's get removed or added that frequently.

> and second the apparmor module would need to strictly add to that list, never override it.

Elaborate? I think `lib.mkForce` and `lib.mkDefault` does cause issues but it should be expected when that happens because you're explicitly changing it rather than the default which is append. Adding a warning isn't great but we could add a note in the option's description.

> With `selinux` we have a module to which we can add it, but the other three should "just work"

Yeah, that's being worked on heh.
