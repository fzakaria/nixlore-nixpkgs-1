From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] {libGL,libGLU}: use the OpenGL framework on Darwin
Date: Sat, 22 Jun 2024 21:24:17 +0000
Message-ID: <321800.c2184193923@nixpkgs.nixlore.dev>
In-Reply-To: <321800@nixpkgs.nixlore.dev>
References: <321800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321800#issuecomment-2184193923
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the following regressions from `nixpkgs-review` (plus manual rebuilds for flaky packages) compared to the corresponding revision of `master` on Hydra:

* `gramps`
* `python311Packages.sphinxcontrib-wavedrom`
* `python311Packages.xcffib`
* `python311Packages.xpybutil`
* `python312Packages.sphinxcontrib-wavedrom`
* `python312Packages.xcffib`
* `python312Packages.xpybutil`
* `xorg.xdriinfo`

The Python failures are all downstream of `xcffib`, and build fine if I disable tests on that package; it uses an `Xvfb` X server to run tests, which seems inherently flaky, but theoretically could have somehow been legitimately broken by this, I suppose. `xorg.xdriinfo` is as described in the original post. `gramps` is some `python311Packages.berkeleydb` tests issue that didn’t show up before and that I don’t understand at all; could just be flaky (though I can’t get it to go through on a rebuild either), but it seems very unlikely to be the result of these changes. Disabling tests fixes that one too. This should be ready to go.

By the way, I want to make clear that my intention is for Mesa to no longer be a channel blocker on Darwin after this. I don’t know how to confirm whether it is or not (if anyone does, please let me know!), but X11 on macOS is very marginal, so I don’t want it to get in the way of anyone’s work unless they specifically choose to care about it; it should not be a big deal for Mesa to be broken on Darwin. Hopefully this will make things easier on the Linux side as well.
