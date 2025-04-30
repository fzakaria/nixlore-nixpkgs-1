From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: fix update script
Date: Wed, 30 Apr 2025 14:01:19 +0000
Message-ID: <403032.c2842091992@nixpkgs.nixlore.dev>
In-Reply-To: <403032@nixpkgs.nixlore.dev>
References: <403032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403032#issuecomment-2842091992
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd rather not touch Ninja package. Since I'm not a maintainer of it. 

I get that, but I think that, since `nix-prefetch` seems broken for the current version of `nixpkgs` when used in a similar way, there is some utility in refactoring the ninja package in this way.

> And I'm not aware of consequences of changes there.

If that helps with your concern, `nix-build -A ninja` still outputs the same derivation after my patch.

> And I see it as unrelated to the update script issue.

Me too, which is why I think it's a good idea to make a PR with my patch and ping the `ninja` maintainers there.

> The choice of nurl over nix-prefetch-url is a matter of convenience for being shorter, cleaner.

It is indeed shorter/simpler. And for now this also fixes the issue, so that is fine. But still I think that, if we can stick to the docs, we should. Just for consistency's sake. But that's just personal preference.
