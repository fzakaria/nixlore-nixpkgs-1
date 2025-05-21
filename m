From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetchurl: remove most mirrors
Date: Wed, 21 May 2025 05:45:28 +0000
Message-ID: <409110.c2896675665@nixpkgs.nixlore.dev>
In-Reply-To: <409110@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110#issuecomment-2896675665
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, sure. But countries have blocked GitHub in the past, as well, and `fetchFromGitHub` is unavoidable. Having reliable access to resources on the internet is a necessary precondition of building packages for a distribution that sources them from thousands of external URLs. If you don’t have that then you need to establish it to have any hope of rebuilding Nixpkgs package sets. Otherwise – well, we do run our own global caching mirror for all these FOD sources that you can get them from instead.

`tarballs.nixos.org` is not a panacea, many things simply don't get cached there, other things vanish from it from time to time (when it gets out of disk space, I assume), and when they do, having a working mirror is useful. And vice versa, when things are blocked, `tarballs.nixos.org` frequently helps.

Thus, I don't see how the above is an argument for removing mirrors or why removal of working mirrors could be a good thing.

> Tor is a different case, since it is of course one of the primary ways of obtaining less filtered internet access. However, I just successfully downloaded https://download-mirror.savannah.gnu.org/releases/freetype/freetype-2.13.3.tar.xz over Tor, so if there was any issue it seems to have been resolved? (And of course there’s no guarantee that the redirector wouldn’t point you to a Tor‐blocking mirror anyway.)

Well, TOR exit node is a bit of a lottery, isn't it?

Maybe I simply get unlucky, but on some of my build machines builds **fail all the time** because  `gnu.org` drops all connections from some countries.
I added `nongnu.org` line there mainly for that reason.

> That’s just unreasonable. There are many critical packages in Nixpkgs that have sources specified solely with HTTPS URLs. ...

Making updates to outdated systems easier does not seem unreasonable to me. In fact, the fact that `pkgs.cacert` can not be built without working certs at the moment feels like an issue to me. I would rather we fix it instead of making it worse.

Also, let's not forget

> Whether the canonical mirror or the dispatcher, when available, should be the first element in the list is unclear to me. I assume that the dispatchers going first has a technical reason and I would be uncomfortable with changing it without knowing the effects of such a change.
