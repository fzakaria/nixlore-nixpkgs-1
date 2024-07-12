From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] miniupnpc: 2.2.7 -> 2.2.8, again
Date: Fri, 12 Jul 2024 07:20:24 +0000
Message-ID: <326402.c2224979346@nixpkgs.nixlore.dev>
In-Reply-To: <326402@nixpkgs.nixlore.dev>
References: <326402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326402#issuecomment-2224979346
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks great to me! I trust you have tested every package touched by this.

Uhh, I tested that they build at least… 🫠

The breaking API change is just two additional parameters that can be set to `NULL, 0` and a renumbering of the return codes, so as long as it builds and any applicable return code checking is updated it should just work. I didn’t try and exercise the functionality of every single package here because there’s way too many of them and “stuff builds” tends to be our rubric for doing updates of libraries anyway. Thankfully a lot of packages had already patched this upstream, so if anything breaks from incorporating those patches it’s on them :)

Of course, I’m happy to be held responsible if any regressions do occur and help out with fixing them, and if there’s any substantive upstream feedback on the patches I wrote I’ll make sure to address them in Nixpkgs as well.
