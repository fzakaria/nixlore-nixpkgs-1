From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTest.nix-upgrade: init
Date: Thu, 22 Aug 2024 12:52:10 +0000
Message-ID: <335672.r2254432110@nixpkgs.nixlore.dev>
In-Reply-To: <335672@nixpkgs.nixlore.dev>
References: <335672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335672#pullrequestreview-2254432110
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can i encourage you to add some more templating and variables so it can support also checking cppnix -> lix (2.91) upgrades as well as perhaps some description of downgrades (the meat of which can be added later)? and maybe lix -> cppnix. if tests for this in both directions are in nixpkgs it should keep us all honest.

Currently this test hardcodes assumptions about which nix version is which in the fallback-paths thing for example. 

(note that we know lix 2.90 ships a broken upgrade-nix. you're also going to find that upgrade-nix (if the upgrade-nix implementation being run is from cppnix rather than lix) from lix *to* cppnix is probably going to fail due to an assumption in upgrade-nix which we since fixed in lix 2.91 caused by failure to consider that the nix pname could change)
