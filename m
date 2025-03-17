From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Git: 2.48.1 -> 2.49.0
Date: Mon, 17 Mar 2025 08:52:02 +0000
Message-ID: <385402.c2728630594@nixpkgs.nixlore.dev>
In-Reply-To: <385402@nixpkgs.nixlore.dev>
References: <385402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385402#issuecomment-2728630594
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't leaveDotGit considered an impurity?

The point of fixed-output derivations is that they're the product of things other than their formal inputs. I don't think using `leaveDotGit` is any more or less impure than relying on, say, downloading a repository from the network in general.

It's clearly _fragile_ – as we see here, using `leaveDotGit` makes it much more likely that the hash of the derivation will be changed in circumstances where that's (presumably) not desirable – but that doesn't make it impure.
