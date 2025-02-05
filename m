From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Wed, 05 Feb 2025 08:57:07 +0000
Message-ID: <376988.c2636114490@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2636114490
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People make a lot of effort to not break the interface, since it causes trouble for all users and downstream developers when their configs simply error out on evaluation.
But even when it's a good idea to change the interface, a lot of the time we do deprecation periods, release notes entry, etc.

I appreciate the goal here, but this could have been accomplished without breaking the interface, by leaving config.nixpkgs.hostPlatform be an elaborated system config but simply adding a second option next to it, which inherits the definitions from options.nixpkgs.hostPlatform without an "apply", and use that to instantiate the pkgs.
This would even make the change a lot more simple, because all the consumers of this interface within nixpkgs wouldn't have to be adapted.
I think you are underestimating the amount of work it causes for everyone involved.
