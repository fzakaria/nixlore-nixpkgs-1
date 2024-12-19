From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prusa-slicer: 2.8.0 -> 2.8.1
Date: Thu, 19 Dec 2024 13:39:32 +0000
Message-ID: <358215.c2554038529@nixpkgs.nixlore.dev>
In-Reply-To: <358215@nixpkgs.nixlore.dev>
References: <358215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358215#issuecomment-2554038529
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! Regarding the curl stuff, I spent an evening a couple of days ago trying to chase down the exact change that broke it in PrusaSlicer. As you might have found out, `curl-7.88.1` is indeed the very last release that works, and the next one `8.0.0` fails. I went more granular and bisected the individual revisions in between those versions.

While I'm not quite done (rebuilding it takes ages, and Nix isn't very keen on doing incremental builds, not even with `ccache` set up, when swapping out dependencies like this), I have narrowed it down to a change between curl/curl@5cc09a84798580b238b11dcd4bd200441d2d5ac8 (where downloading does work) and curl/curl@1c9cfb7af368feefb522caf81b052ee742a76da8 (where it's broken).

From the [commit log](https://github.com/curl/curl/commits/curl-8_0_0?after=47ccaa4218c408e70671a2fa9caaa3caf8c1a877+174) none of the 5 changes in between stand out at all to me like a smoking gun. So even if I do narrow it down, I doubt I could figure out what needs to be fixed in PrusaSlicer. But at least it's more meat on the bones to create a proper upstream issue. 

I'm not even aware if there is an issue to track this? I did find [this](https://github.com/prusa3d/PrusaSlicer/issues/11059) which is most likely caused by the same bug, but that just mentions it in relation to `prusaslicer://` URIs opened from the browser, while my above tests were done with the in-program Printables tab.
