From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 15:30:44 +0000
Message-ID: <330917.c2265651759@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2265651759
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But one thing I would like to bring to the table here: the possibility to replace `linux_zen` with Cachyos one, even as it is right now, this is way more tweaked than Nixpkgs' Zen. It's almost as a superset.
> 
> Would like this to be considered!

I'm wondering about xanmod too. I think out of these three downstream kernels, cachy's maintainers are the most transparent about applied patches and config changes, as it's just a patchset applied over the upstream sources. 

With zen all you have is a repo with patched sources and it's a pain to figure out all the changes. 

Xanmod is a bit better but not really, it has a patches repo but it's not clear which patches ultimately get applied and more importantly, which config changes are needed - you need to look at the commit list on their repo with the full kernel sources for that. Even then the purpose of config changes may not be clear if they were all squashed into one commit titled "Version x.y.z".

Cachy seems to be the one that's the easiest to maintain in nixpkgs and it has similar patches to the other two. If we're dropping zen, I'd vote for dropping xanmod too unless it has some important feature I'm not aware of.
