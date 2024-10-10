From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: order pool sync services before final.target
Date: Thu, 10 Oct 2024 19:04:48 +0000
Message-ID: <347329.c2405841247@nixpkgs.nixlore.dev>
In-Reply-To: <347329@nixpkgs.nixlore.dev>
References: <347329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347329#issuecomment-2405841247
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: NUT, I was thinking of https://github.com/NixOS/nixpkgs/pull/344940.

> I think it would be really helpful if one could link to some docs or some comment explaining this possible behavior of systemd a little bit further. Having such link in the PR (or IMO in the commit message) makes it much easier to later understand why that config was added (esp. in case that behavior of systemd needs to change in the future).

Good idea, but the only place I remember that talk about this is `man systemd.special`, and it doesn't really go into enough details (or I haven't found them).

I'm also the author of the apcupsd.nix module, but that was like 10 years ago. I guess I did the same trial and error testing and came to the conclusion that `before = [ "final.target" ]` was a good thing to have back then too :-)
