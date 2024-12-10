From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Tue, 10 Dec 2024 18:47:22 +0000
Message-ID: <357053.c2532603708@nixpkgs.nixlore.dev>
In-Reply-To: <357053@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#issuecomment-2532603708
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this mean we need to wait until minVersion > 2.15

Things that will happen before: flakes will be stabilized, I'll finish university.

> Am I missing anything?

No, I think you're right. It kinda sucks that this took so long to surface, but that's probably the price we have to pay given that this feature and everything around it was unused for so long and thus got almost no testing.

I see the following options:

* bump minver, but still allow 2.3 as an exception now that it behaves correctly.
* keep the `-f .attrs.sh` fallback (meh).

Minver is bumped very conservatively since you'd essentially block people from very old systems to upgrade in one go.
OTOH these versions are just dead and don't receive any support as opposed to Nix 2.3 and at some point you'll have to make a cut and now we have a compelling reason to do so.

I'm not convinced that we'll make the "minver"-call quickly, so my suggestion would be to continue with the `-f .attrs.sh` for now and defer the other part. That being said, I think it's still worth gathering opinions now to move forward.

---

cc @mweinelt @infinisil @K900 @emilazy 
To summarize the above: we'd like to be able to use `NIX_ATTRS_SH_FILE` ONLY for `__structuredAttrs = true;` which points to the location of `.attrs.sh` (which is not necessarily `NIX_BUILD_TOP`, e.g. for `nix develop`). This change is now in the 2.3 release branch of Nix. However, the feature is broken in Nix from 2.4 to 2.15 because it points to the wrong location in the build sandbox[1].
We'd like to get rid of the `if [ -f $NIX_ATTRS_SH_FILE ]; then ... elif [ -f .attrs.sh ]` stuff (not only in stdenv, but in any derivation using a custom builder). The idea I have is to bump minver aggressively (i.e. to 2.15), but still keep Nix 2.3 as an exception given somewhat popular demand (and the fact that it's still maintained).
This would mean that you'll need to switch to 23.11 first before you can upgrade to 25.05 since that one has 2.18 as default Nix. Upgrades fro 23.05 would still be possible if we allow the latest patch-versions of 2.13 and 2.14.

I decided to just ping a bunch of people who are heavily involved in nixpkgs given that we don't have a real architecture team that I could consult on that.

[1] seems as if it was my patch that introduced the issue, but it took almost two years until it got caught since `__structuredAttrs` is hardly used. But still, apologies for that!
