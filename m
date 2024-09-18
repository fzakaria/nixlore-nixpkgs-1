From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Wed, 18 Sep 2024 13:54:21 +0000
Message-ID: <341596.c2358539867@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#issuecomment-2358539867
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still may run into “difficulty” with ZFS LTS (currently 2.1.x). No signs of 2.3 (which would EOL 2.1.x), and it’s not clear that 2.1.x will ever be compatible with the next LTS release.

I still agree with deprecating and removing this attribute. I went through all the Nixpkgs default Kernel bumps back to the bump to 5.4 in Jan 2020, and the latest ZFS release was compatible with each just-bumped-to-version. So I don’t think there’s much value having an attr that just points to the default linuxPackages 99.9% of the time. (Again, ZFS LTS may need something different, but I argue that’s already a deliberate non-default.) 

Finally, I’m sorry for the trouble that came out of trying to make this attr’s value dynamic.
