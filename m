From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-web: how to customize config.json?
Date: Fri, 12 Apr 2024 05:15:34 +0000
Message-ID: <286503.c2050992937@nixpkgs.nixlore.dev>
In-Reply-To: <286503@nixpkgs.nixlore.dev>
References: <286503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286503#issuecomment-2050992937
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something that I feel isn't handled well by overriding is Add-ons. Some add-ons, such as [this one](https://github.com/jumoog/intro-skipper), dynamically inject code into the web files. For example the linked intro skipper add-on injects at least one `script` tag into `index.html`. Overriding `index.html` seems like bad practice to me since _what's_ injected _where_ could change.

Unfortunately I don't think we can get very close to a "good" solution to this or plugin management in general, let alone wider jellyfin config/setup issues.
It simply isnt currently very friendly to the idea.

Maybe a onetime inital setup process for this service would be nice to have but not sure if that is worth the time to attempt.

> Guess I could override the output of the `jellyfin-web` package, but as mentioned by @nu-nu-ko above that feels messy. Open to suggestions if anyone has ideas.

Imo the only real solution is an upstream change such that modifying this file as a user is pointless anyway, or more impactfully and unfortunately more unrealistically creating some alternative to add-ons needing to change this file either.
Sometimes we just have to use jank to get around jank.
