From: "kbdharun" <kbdharun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tldr: 1.6.1 -> 3.3.0; switch to tldr-python-client
Date: Sat, 11 Jan 2025 17:00:00 +0000
Message-ID: <372718.r2545082574@nixpkgs.nixlore.dev>
In-Reply-To: <372718@nixpkgs.nixlore.dev>
References: <372718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372718#pullrequestreview-2545082574
X-GitHub-Login: kbdharun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thanks for the change.

I am a maintainer with the upstream project and the Python client is actively maintained and compliant with the latest client specification. It is also officially packaged across various Linux distributions, the C client is indeed currently unmaintained and is lagging from the client specification a lot so IG we can open a discussion to archive it upstream (since no new contributors/maintainers have raised interest for it).

Regarding the C client (in other repos), we already have updated our Homebrew references in README and Wiki to point to our Rust client (as a drop in replacement). So the main Homebrew package in future there too can be updated to the Python client (like here) or Rust client (that is packaged under Nix too [here](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/tl/tlrc)).

---

For those unaware about tldr clients and working, the Python client uses a Git first and cache next approach (i.e. fetches the page from GitHub first then updates the cache for offline use so the latest version is always showed). But the Rust client works similarly to the C one with a cache first approach where the page's archive is downloaded fully to the cache then displayed (and real-time changes are dependent on user's update interval configuration).

Reviewed-by: kbdharun <kbdharun@users.noreply.github.com>
