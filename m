From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [24.05] backport fcgiwrap instances fix for local privilege escalation issue
Date: Fri, 02 Aug 2024 18:41:17 +0000
Message-ID: <331465.c2265944696@nixpkgs.nixlore.dev>
In-Reply-To: <331465@nixpkgs.nixlore.dev>
References: <331465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331465#issuecomment-2265944696
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Herwig Hochleitner (2024-08-02 12:10:50)
> > I just added a `chown` in the existing `preStart` script, so that gets taken
> > care of automatically.
> 
> Do you think that's something that should go to unstable? I could help with
> forward-porting that ...

I think that, ideally, the smokeping module on master should instead be updated
to put the cache files in the proper FHS directory managed by systemd with
`CacheDirectory` (something like `/var/cache/smokeping`). But that could
require more work and is out of the scope of the current PR, and should
probably be discussed with the maintainers of that particular module.
