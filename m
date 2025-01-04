From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_14: fix build
Date: Sat, 04 Jan 2025 10:40:37 +0000
Message-ID: <368091.c2571234689@nixpkgs.nixlore.dev>
In-Reply-To: <368091@nixpkgs.nixlore.dev>
References: <368091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368091#issuecomment-2571234689
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for my delayed responses, have quite much to do on multiple ends currently.

First of all, for those who are interested, feel free to review https://gerrit.lix.systems/c/lix/+/2346, this should fix the underlying bug.

> In that case, a proper fix for now would be to add outputChecks for the other outputs, including man, too, right?

I'm afraid I don't follow: if we ever get into the situation that only a part of the postgresql store-paths are cached on cache.nixos.org, the list of outputs to check would be incomplete again because the current implementation only adds the output-paths to it that are not registered already in your local store.

I may be missing something, but I'm not sure if we can do much here, actually.
The one end is answering why the cache is incomplete (perhaps a restart of Hydra while it was busy uploading postgresl store-paths to S3:  for non-structuredAttrs drv this was never an issue because you need structuredAttrs+outputChecks to trigger the bug, in that case derivations would probably be built again and the missing paths uploaded then). But that's just a theory.

Don't get me wrong, I'd be very happy to be proven wrong here!
Because the conclusion I draw from my thoughts is what I stated already: backport the fix to as many CppNix versions as possible. And drop support for all versions that don't receive patches in nixpkgs.
