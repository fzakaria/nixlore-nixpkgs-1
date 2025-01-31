From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Limited number of Nextcloud apps available
Date: Fri, 31 Jan 2025 11:44:30 +0000
Message-ID: <332780.c2627011580@nixpkgs.nixlore.dev>
In-Reply-To: <332780@nixpkgs.nixlore.dev>
References: <332780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332780#issuecomment-2627011580
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I had an interesting chat a few days ago with @britter where I got asked how we test nextcloud apps: what I basically do is checking if they all build and if we can package those w/o additional customizations (such as recognize) and that's pretty much it since it's pretty safe to assume that these will just work with our integration.
So the guarantee we effectively give is, it's as functional (or as broken) as in a stock Nextcloud installation.

Now, one may argue that distributions should provide a somewhat curated package-set which is something I don't consider realistic here at all. If we're all fine with that (I am!), I'd say carry on. Mostly bringing this up because I talked about it recently and to see if others disagree (cc @dotlambda @bachp @onny).

> and unmaintained apps are not going to get updated

I assume these get rotated out of our package set when they don't update `appinfo/info.xml` anymore (because of being unmaintained), right? Is there another way to derive that an app is unmaintained from the metadata? Because if an app is actually unmaintained, that would still be a reason for me to drop it.

> apps that don't work OOTB like recognize, but that should be doable.

Is there any way to find out if something has external dependencies (even if these get magically installed by default) in some of the appstore metadata? Didn't find anything helpful in `info.xml`.
Also, what's the growth rate of Nextcloud the appstore btw? If we're talking about <3 new apps per update from us we'd have to check for external dependencies, I might be OK with that. But for more I'm not sure if we'll actually want to do that (happy to get more opinions, especially on that).
