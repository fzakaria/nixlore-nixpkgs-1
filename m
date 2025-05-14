From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] perlPackages: unbreak packages that no longer seem to be broken
Date: Wed, 14 May 2025 04:06:25 +0000
Message-ID: <406708.c2878591502@nixpkgs.nixlore.dev>
In-Reply-To: <406708@nixpkgs.nixlore.dev>
References: <406708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406708#issuecomment-2878591502
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar, yeah it's lame. I wish `nixpkgs-review` would build all unbroken packages and their dependencies (or at least provide an option for doing so), but alas it does not.

I don't think this is nixpkgs-review's fault - it just grabs the list of changed outputs from the CI artifacts... The question is, why does the GH actions don't detect these changes - something that is also apparent when looking at the commits it gives the PR. I posted this question on the tracking issue for the ofborg -> GH CI thread.

However, we might be able to trigger ofborg to automatically build all of these attributes if you'd change the `perlPackages` commits' titles' prefix, to `perl540Packages` - similarly to the common mistake of `python3Packages` v.s `python312Packages`. However, I am not sure, since:

https://github.com/NixOS/nixpkgs/blob/48f276a14f7ae44816ea5226d203787644fa1aeb/pkgs/top-level/all-packages.nix#L10097-L10101

Is not very analogous to these:

https://github.com/NixOS/nixpkgs/blob/48f276a14f7ae44816ea5226d203787644fa1aeb/pkgs/top-level/all-packages.nix#L6571-L6572
