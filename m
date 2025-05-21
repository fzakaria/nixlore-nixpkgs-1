From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetchurl: remove most mirrors
Date: Wed, 21 May 2025 05:18:44 +0000
Message-ID: <409110.c2896631287@nixpkgs.nixlore.dev>
In-Reply-To: <409110@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110#issuecomment-2896631287
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also
> 
> 3. The user is running `nix-build` on a host from a country that a particular mirror does not want to work with, or the user has all of its traffic routed through TOR.
>    In this case, default mirrors frequently refuse to work, and thus alternatives are very useful.
>    **In fact, I know for certain that the removal of `https://download.savannah.nongnu.org/releases/` line will break over-TOR builds for packages hosted on Savannah.**

Well, sure. But countries have blocked GitHub in the past, as well, and `fetchFromGitHub` is unavoidable. Having reliable access to resources on the internet is a necessary precondition of building packages for a distribution that sources them from thousands of external URLs. If you don’t have that then you need to establish it to have any hope of rebuilding Nixpkgs package sets. Otherwise – well, we do run our own global caching mirror for all these FOD sources that you can get them from instead.

Tor is a different case, since it is of course one of the primary ways of obtaining less filtered internet access. However, I just successfully downloaded https://download-mirror.savannah.gnu.org/releases/freetype/freetype-2.13.3.tar.xz over Tor, so if there was any issue it seems to have been resolved? (And of course there’s no guarantee that the redirector wouldn’t point you to a Tor‐blocking mirror anyway.)

> 4. When the `/etc/ssl/certs/ca-certificates.crt` is outdated, like when updating a really old NixOS system to a new release, the HTTPS mirrors might not work.
>    **Thus, removal of unencrypted mirrors will break such updates (and `tarballs.nixos.org` won't help!).**

That’s just unreasonable. There are many critical packages in Nixpkgs that have sources specified solely with HTTPS URLs. Getting an up‐to‐date certificates list is the one of the first steps in reviving such an ancient system. I cannot imagine any situation where working around it by randomly having HTTP and FTP URLs for some small semi‐random subset of packages solves this problem for anyone, since they will inevitably have to deal with HTTPS anyway.
