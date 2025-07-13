From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryninja-free: 5.0.7486 -> 5.0.7648
Date: Sun, 13 Jul 2025 11:05:46 +0000
Message-ID: <424453.c3066973882@nixpkgs.nixlore.dev>
In-Reply-To: <424453@nixpkgs.nixlore.dev>
References: <424453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424453#issuecomment-3066973882
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that we are generally fine with `fetchurl` for such things, because what we’re distributing is essentially akin to a `download-and-install-binary-ninja.bash` that even requires a `--yes-i-understand-it-is-not-foss` to run. Understanding the terms of the licence the specific software is under is on the user to do before they bypass the warning (and you can set more fine‐grained exceptions in the Nixpkgs configuration). `requireFile` tends to be for packages where there is just no public URL that isn’t itself blatant copyright infringement, yes.

Where it gets dodgy is e.g. derivations for warez or when the derivation is itself doing something that blatantly violates the licence (since then that raises the question of whether we’re distributing a DMCA‐violating circumvention tool or whatever). The use of the Wayback Machine introduces another variable here that could potentially be weird, but also it’s kind of on the Internet Archive rather than us. *shrug*

It’s common across the tree, anyway, so I don’t think Binary Ninja has to be a less‐convenient exception even if we wanted to talk about moving away from this in general.
