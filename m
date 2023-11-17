From: "slotThe" <slotThe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Add withCompressInstall flag
Date: Fri, 17 Nov 2023 07:22:03 +0000
Message-ID: <267946.c1815858129@nixpkgs.nixlore.dev>
In-Reply-To: <267946@nixpkgs.nixlore.dev>
References: <267946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267946#issuecomment-1815858129
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >  I've explicitly included gzip in the dependencies for the default case now.

> You placed that in the buildInputs rather than in nativeBuildInputs. Since gzip only includes cli programs, I would assume, that emacs does not need those during runtime to decompress files but would use a linked library for that.

Good catch, thank you!

> > but is slightly faster for some operations

>    Benchmarks?

I don't have any explicit benchmarks (and can't think of a reliable way to properly benchmark this off the top of my head). It's a matter of doing a thing and doing a thing without having to decompress things first; tbh, no matter how small the gain, this still seems worth-it to me.
