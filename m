From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] plover: unbork and move to by-name
Date: Wed, 30 Jul 2025 17:14:22 +0000
Message-ID: <419593.rc2243372074@nixpkgs.nixlore.dev>
In-Reply-To: <419593.rc2241030643@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev> <419593.rc2241030643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593#discussion_r2243372074
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plover-stroke/default.nix b/pkgs/development/python-modules/plover-stroke/default.nix

Right, this is the problem I faced as well: the packages can be added separately, but then there's a consumer package that uses them (which is the real test of the packages) that has to sit on a PR stack above them, so making changes becomes costly, and you end up making changes to the packages to suit their consumer, which rationale isn't visible in the PR that makes the change.  IMO it's clearer to keep the logical change together in the PR, even if it consists of multiple packages.
