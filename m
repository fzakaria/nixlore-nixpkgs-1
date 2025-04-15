From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/anubis: Add common Open Graph and webmaster email settings
Date: Tue, 15 Apr 2025 04:27:47 +0000
Message-ID: <398483.c2803754810@nixpkgs.nixlore.dev>
In-Reply-To: <398483@nixpkgs.nixlore.dev>
References: <398483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398483#issuecomment-2803754810
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some poking around, it appears that mkDefaultOption is in fact the cause of the bug, and why the options aren't getting merged. Since mkDefaultOption is the function that sets the defaultOptions for each instance, if an option isn't listed in commonSubmodule then it won't get updated from defaultOptions.

I think I might be able to fix this, and get rid of mkDefaultOption by using lib.recursiveUpdate instead, or similar, so I think I'll work on that, and maybe make a new PR for it? Not sure what would be best.
