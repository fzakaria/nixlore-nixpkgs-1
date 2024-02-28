From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: add `extraConfig` / `extraScripts` options for WirePlumber 0.5
Date: Wed, 28 Feb 2024 16:36:51 +0000
Message-ID: <292115.c1969384242@nixpkgs.nixlore.dev>
In-Reply-To: <292115@nixpkgs.nixlore.dev>
References: <292115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292115#issuecomment-1969384242
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 I've created this PR now to try and fix the lack of an `extraConfig` option for WirePlumber. I'm not quite sure about some details yet though:

Do you know if WirePlumber `.conf` files (pre 0.5) can be split into multiple files in a `conf.d` of the same name? I couldn't find anything about that and in some very basic tests that didn't seem to be the case. If you can't split up `.conf` files in 0.4 I'll have to patch together a single config file from strings to link into the `configFiles` env. Not sure how duplicate definitions in `.conf` files work for 0.4 either though and I haven't gotten around to testing that. If duplicate definitions don't work or conf files don't support merging of objects, then users would have to copy the whole (or parts of the) default `.conf` file into their config, not just what they want to change.

All in all, this is not looking quite that trivial if `extraConfig` should work well and allow configuration of every aspect of WirePlumber. Perhaps reverting would be better until 0.5 lands after all...
I'm quite honestly a bit stressed out by how much breakage my changes have caused and want to get further changes right
