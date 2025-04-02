From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Wed, 02 Apr 2025 21:27:24 +0000
Message-ID: <327982.c2773781556@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2773781556
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In case it's of any use to anyone here: I've created [this derivation](https://git.isincredibly.gay/srxl/dotfiles/src/branch/main/nixpkgs/packages/zen-browser.nix) to build Zen from source, and I've been using it in my NixOS configs for about a month now with no issues. It's not perfect, and has a few rough edges, but it utilizes the existing `buildMozillaMach` infrastructure to build it, instead of trying to wrestle surfer into working in a builder (which, as far as I can tell, is mostly just there to apply the Zen patches to a Firefox source tree that it downloads, configures, and calls into mach to do the actual build).
> 
> A few pitfalls I've noticed:
> 
> * As per the comment there, `vips` should really be in `nativeBuildInputs`, but the sharp npm package wasn't seeing the library if it was outside of `buildInputs`. As far as I'm aware, because `vips` is only being used during the build process and not in any actual binaries produced, it should be in `nativeBuildInputs`, but I never really bothered to figure out why that didn't work since putting it in `buildInputs` is fine for my use cases.
> * I had to turn off `pgoSupport`, because it was making the builds get stuck during the profiling stage. My theory as to what was happening was the profilng stage was starting the browser and loading a script to immediately close it, but for some reason that script was never run, making the profiler wait endlessly for the browser to close while it just sat there (maybe the initial setup screen blocks script execution or something?). I haven't concretely looked into this, and I'm not sure how to troubleshoot it.
> * The produced browser stores all of it's stuff in `~/.mozilla/zen`, and not `~/.zen` like the officially distributed binaries. `zen --version` also reports `Mozilla Zen` which feels wrong. Smells to me like those would have the same (or at least a similar) cause, but I don't know enough about how everything in `buildMozillaMach` ties together to figure out what's causing that.
> 
> Aside from those problems, the derivation produces a perfectly functioning Zen Browser binary - I've not noticed any issues with it in the month I've been regularly using it as my main browser. I'm not particularly interested in refining this into a point where it would be suitable for nixpkgs submission, but maybe it's of some use to the people in this issue working on getting it submitted.

Thanks for the example I really appreciate your work, but I think we need to make it not reliant on surfer the cli and more reliant for repoduciabilty issues nix which means applying patches to source which is located `src/**/*.patch` since surfer is impure which means it could cause issues in the future.


But the main issue that zen is not stable after the last incident and i and many contributors have said wait till stable so this why pr #363992 is drafted.
