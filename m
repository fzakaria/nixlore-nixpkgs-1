From: "jlbribeiro" <jlbribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] granted: 0.37.0 -> 0.38.0
Date: Tue, 04 Mar 2025 05:07:18 +0000
Message-ID: <386691.c2696217572@nixpkgs.nixlore.dev>
In-Reply-To: <386691@nixpkgs.nixlore.dev>
References: <386691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386691#issuecomment-2696217572
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambroisie regarding
> Why there is a `withFish` option on the package? Is it because of the `substituteInPlace` (and reducing the closure size)?

Not having the full context, it seems to have been introduced here: https://github.com/NixOS/nixpkgs/pull/249911


Regarding
> And rely on the user's PATH containing `fish`?

Not sure how "standard" that is, but worth considering just to remove the `withFish` condition (while not introducing the `fish` package). Given the replacement is a manual `patchShebangs`, I'd go with `--replace "/bin/fish" "/usr/bin/env fish"` for that, then.
@digyx, would you be available to test that change (and how it affects https://github.com/nix-community/home-manager/pull/6549)?

Again, I'd still prefer a separate PR to unblock this update.
