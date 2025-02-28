From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statping-ng: init at 0.92.0
Date: Fri, 28 Feb 2025 22:13:31 +0000
Message-ID: <371906.r2651853167@nixpkgs.nixlore.dev>
In-Reply-To: <371906@nixpkgs.nixlore.dev>
References: <371906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371906#pullrequestreview-2651853167
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package.nix file... looks very different from what we normally do in nixpkgs. No blank lines, odd ordering of attributes. In general we try to order the arguments by the "flow" of what happens. Source first, then configurePhase, then buildPhase, then checkPhase, etc..

Consider running nixpkgs-hammering, might help with some of that: https://github.com/jtojnar/nixpkgs-hammering

Other than that - make sure to look at a few other packages, possibly those using similar infrastructure, and mimic what we do there.

Also make sure to remove everything that is not needed.
