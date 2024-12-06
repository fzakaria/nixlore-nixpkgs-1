From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: increase uwsgi buffer size
Date: Fri, 06 Dec 2024 14:57:45 +0000
Message-ID: <359037.c2523433928@nixpkgs.nixlore.dev>
In-Reply-To: <359037@nixpkgs.nixlore.dev>
References: <359037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359037#issuecomment-2523433928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which send a lot of cookies?

derp, I answered that question in my head but didn't write it down.
It is caused by to big cookies like the ones set by oauth2-proxy in one of the setups I manage (https://gitea.c3d2.de/c3d2/nix-config/commit/3d6b1cfd069faf53b96228bddd21914449e87507). I tested it a bit 4 months ago and I think doubling the default of 4096 felt reasonable. Unless the cookies are gigantic (which I hope they are not) this should be good to go for many usecases.



> Honestly I have no idea how to find a sane value for this.

I think it is trial and error. Setting it to big might open DOS possibilities or make them easier to exploit?

> If you say we should just set it to 8k at first and see if that solves the problems, I'm happy to change it that.

If it solves the problem for you than we are already two and then I think this is a good, sane default.

---

TLDR: we change it to 8192 and I approve and merge?
