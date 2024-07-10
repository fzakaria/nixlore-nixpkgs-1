From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pollymc-unwrapped: init at 8.0
Date: Wed, 10 Jul 2024 08:05:33 +0000
Message-ID: <325889.c2219827789@nixpkgs.nixlore.dev>
In-Reply-To: <325889@nixpkgs.nixlore.dev>
References: <325889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325889#issuecomment-2219827789
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so.. what do i need to do?
close PR?

This is what i recommend. I am by no means an arbiter in this, though

> There are Discord clients like Vencord (allows some paid features such as screensharing in 1080p) available in Nixpkgs using that obviously goes against Discord's TOS. 

Did I ever say that wasn't also a legal grey area and isn't a risk to nixpkgs?

> Hosting modded versions of popular applications have been common to GitHub.

Let's call a spade a spade: this isn't a "modded" version of a popular application, this is a cracked version. The main reason it exists is to remove DRM inline with Mojang's EULA and allow for online play with no ownership of an account via alternative auth servers. I'm not sure why we're trying to act as if it's anything different

Regardless, how does something being hosted on GitHub mean it's ok? ..I don't understand your point here

> If Minecraft wants to take down pollymc and its derivatives, I think they would strike the code repo first.

They could at any point, and I wouldn't be surprised if they did. Why should we wait for this and risk an incident with them?

I'd also be concerned by setting this as a precedent. Following the logic here and above: should we just start packaging any code off GitHub? What if the code is stolen? Leaked from a proprietary company? I don't think basing these decisions off companies not taking down repositories *yet* is at all viable long-term.

> I am all for changing the license to Minecraft launchers in nixpkgs to lib.licenses.unfree.

This wouldn't make much sense -- plenty of launchers are FOSS and do not include unfree assets, including this one. The actual issue with this package and why it shouldn't be built is not because it's "unfree", but because it would make nixpkgs complacent in breaking a third party's EULA and it may be **illegal** in some users' areas. Conflating unfree software with this is a misuse of the license attribute


I would also like to reiterate: ***this is unmaintained software***. It is out of date by almost a year and has been forked by a common contributor. Even if you can look aside the many legal issues with this package, I would highly advise against merging this as it will be dead on arrival. As an alternative I would recommend waiting on (or making) the follow up PR to https://github.com/NixOS/nixpkgs/pull/313011, where Fjord - the aforementioned fork of this project - was packaged. It no longer has many (any?) of the legal issues mentioned here as it re-added DRM, but still keeps the more legal features of pollymc such as support for FTB modpacks and alternative auth servers
