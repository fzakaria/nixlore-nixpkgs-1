From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: GTK 2 removal
Date: Thu, 23 Jul 2026 21:35:55 +0000
Message-ID: <410814.c5063773951@nixpkgs.nixlore.dev>
In-Reply-To: <410814@nixpkgs.nixlore.dev>
References: <410814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410814#issuecomment-5063773951
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there are so many packages left—a lot of which could hopefully be migrated to GTK 3—I want to suggest an alternative to removing the gtk2 package and all reverse dependencies.
If we decide that gtk2 needs to be gone by a certain date, e.g. in time for 26.11, we could turn the package into an empty shell and mark it broken. This would allow us to keep all those reverse dependencies around—though in a broken state—for a while.
Using `meta.problems.broken` we could even specify a custom message encouraging people to migrate the reverse dependency they use to GTK 3.
