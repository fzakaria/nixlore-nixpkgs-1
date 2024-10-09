From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.plover-lapwing-aio: init at 1.3.4
Date: Wed, 09 Oct 2024 16:28:00 +0000
Message-ID: <347354.c2402784140@nixpkgs.nixlore.dev>
In-Reply-To: <347354@nixpkgs.nixlore.dev>
References: <347354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347354#issuecomment-2402784140
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> plover is both a library and an application.

Just because a plugin requires it does not mean it is a library. It is still an application and should be outside python-modules.

> My approach here is very similar to nbqa's, with the main difference that Plover plugins depend on plover as a library, so can't be dependencies of plover itself without causing a dependency cycle. Instead, after building Plover, I build a Python environment with both Plover and the plugins available.

As is often the case with python applications, we can remove `plover` from the plugin's dependencies using `pythonRelaxDepsHook`. We can use `toPythonModule` for testing if needed.

> Could you be more specific? I think this adheres to most of those points. I'll add pyproject support.

I would like you to check the list I have shown you one by one, but some packages have no pyprojects, build-systems and tests, and the commit messages do not match our guideline.

> I didn't think this was a lot of changes — it's just a few small packages and they're mostly interdependent 😅 I can break it down into some smaller PRs but they'll need to be merged in a specific order.

It is a bit much to change, but I don't think it is too much if you are familiar with this area and follow the above list well.
But as it is, we will soon have more than a hundred comments.

I am not asking you to split up your PRs and send them all at once. I am asking you to submit a small PR, review it, revise it, merge it, and repeat the cycle.
Don't you think that makes our tasks a lot easier?
