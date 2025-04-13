From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gupnp-igd:_1.2.0_=E2=86=92_1.6.0;_gupnp-igd:_re?= =?utf-8?q?factor;_libnice:_refactor_and_switch_to_gupnp-igd=5F1=5F6?=
Date: Sun, 13 Apr 2025 09:53:34 +0000
Message-ID: <395063.c2799885771@nixpkgs.nixlore.dev>
In-Reply-To: <395063@nixpkgs.nixlore.dev>
References: <395063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395063#issuecomment-2799885771
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the current status here? I remember seeing you talk about solutions for wxwidgets on Matrix, I think?

the status is basically: libnice has this pr, wxwidgets/wxpython is trivial to upgrade, libmateweather has an upstream PR adding libsoup_3 support (which we can cherry-pick), and most consumers of webkitgtk_4_0 can be updated trivially, leaving less than 50 packages on old libsoup_2_4 transitively.

I checked the list of colliding libsoups before and after this PR; this PR reduces the total number of collisions, but will "shift" those collisions to some other packages that need subsequent fixes. I already started work on those fixes, and very few things actually gave me trouble. I believe i can do all the fixes needed within a ~week.
