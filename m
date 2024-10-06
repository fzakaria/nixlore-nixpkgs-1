From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyproj: change data dir priorities
Date: Sun, 06 Oct 2024 17:08:33 +0000
Message-ID: <282139.c2395511441@nixpkgs.nixlore.dev>
In-Reply-To: <282139@nixpkgs.nixlore.dev>
References: <282139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282139#issuecomment-2395511441
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you actually want to embed only a subset of projdata in a docker image, am I right? I guess it's for saving space?

In this case, I think we should probably package proj-data, because we don't currently (or I didn't find it), and that's a shame. Then, this derivation would be an arg to proj derivation, probably behind a  `withProjData` flag.

Then, you could use your derivation with `proj.override { proj_data = proj_data; withProjData = true; };` to build your docker image.

In short, I think that what's missing from the packaging standpoint is actually an argument in the proj derivation. Would that fix your issue?
