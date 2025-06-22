From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_ham: init
Date: Sun, 22 Jun 2025 11:22:59 +0000
Message-ID: <389291.c2994133653@nixpkgs.nixlore.dev>
In-Reply-To: <389291@nixpkgs.nixlore.dev>
References: <389291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389291#issuecomment-2994133653
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  We don't keep EOL kernels around, but dropping the attribute would be a breaking change. If this had been set to an LTS kernel, there wouldn't be any big problem, but since it was set to a kernel that's still newer than the latest LTS and now EOL, we have to figure out the least breaking way to keep it around while still following our security practices.

The fact that this is both an EOL kernel (and we have a common way dealing with this on both stabel and unstable) and that this was done without consulting the kernel maintainer team (the no-new-flavours rule wasn't introduced yesterday) is enough for me to remove it from stable.

To be clear, I don't think this was done with bad intentions and I'm not mad at anyone here. But I think it's reasonable to expect people to ping the maintainers of an ecosystem when making changes to it, especially when it comes to "mission-critical" components such as stdenv or the kernel.

That we're cleaning up after this rule was broken -- even I assume not intentional -- sets a bad precedent IMHO.

If we enable it by default everywhere, downstream users don't even need to build their own kernel / maintain their own config, but only need to fix an eval error.
