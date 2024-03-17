From: "martinjlowm" <martinjlowm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: add giflib build dependency
Date: Sun, 17 Mar 2024 20:28:28 +0000
Message-ID: <296681.c2002607141@nixpkgs.nixlore.dev>
In-Reply-To: <296681@nixpkgs.nixlore.dev>
References: <296681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296681#issuecomment-2002607141
X-GitHub-Login: martinjlowm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Odd, I've been thus far able to build Bruno on Darwin machines. The docs indicate `giflib` and others are optional, but perhaps they are required the way Bruno is using them. I'm tempted to say "why not" even if `giflib` is optional, but I'd still ideally like to reproduce the failure you are getting.

That's fair. I didn't look into the optionality part - I simply assumed it was required because of the node-gyp error.

It looks like it's evaluated from https://github.com/Automattic/node-canvas/blob/master/binding.gyp#L24 - my guess is that https://github.com/Automattic/node-canvas/blob/master/util/has_lib.js#L25-L51 returns true and assumes that pkgconfig(?) can find it during compilation.

Yeah... I have giflib installed via Homebrew (which I'm in the process of migrating away from), so it finds that in /usr/lib. I just removed it and now it installs without issues.

It feels a bit silly to force the giflib dependency here just because that logic has its own way of finding dependencies.
