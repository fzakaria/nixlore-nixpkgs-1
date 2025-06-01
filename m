From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: add OpenGL, OpusFile and LZO as dependencies
Date: Sun, 01 Jun 2025 18:01:17 +0000
Message-ID: <412757.c2927625744@nixpkgs.nixlore.dev>
In-Reply-To: <412757@nixpkgs.nixlore.dev>
References: <412757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412757#issuecomment-2927625744
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fpletz @jcumming OpenTTD supports building with allegro as an alternative graphics backend. Do you think it would be worthwhile to add that as an option? Allegro adds about 300-400 MB as (recursive) runtime dependencies.

> Also OpenTTD can be built without graphics support as a dedicated server. The same question arises there, should we add a openttd-dedicated package?

I think a good goal is to ensure that our users have the best experience with the default packages and yet provide options for power-users (typically through overrides). 

A pattern I've seen elsewhere in nixpkgs that I like is:
 - provide a common.nix that exposes all of the options
 - have a curated lists of options for the default package
 - provide a `headless` or `server` option 

Examples are `openssh` and `mpd`, but maybe we can come up with something more elegant?
