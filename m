From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing python dependency for `bashreadline` of `bcc`
Date: Sun, 21 Jul 2024 12:31:48 +0000
Message-ID: <328743.c2241594737@nixpkgs.nixlore.dev>
In-Reply-To: <328743@nixpkgs.nixlore.dev>
References: <328743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328743#issuecomment-2241594737
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmpf, we don't even really need elfutils here as we know our readline version is recent enough in nixpkgs, let's just remove that code and pick the new symbol directly.

(I've reproduced the bug this fixes with the old symbol name)

I'm also fixing that we need to pass the path to libreadline manually on nixos, it's still possible to override it with -s and another path.

(But frankly I consider these bcc scripts to be examples that can be hacked rather complete examples, so if it doesn't work 100% you ought to be able to figure it out -- the bpftrace tools/bashreadline.bt has the exact same problems (missing the first command & not hooking the right path) and I don't think it really matters)
