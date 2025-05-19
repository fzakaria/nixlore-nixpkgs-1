From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Mon, 19 May 2025 14:56:04 +0000
Message-ID: <368048.r2851074202@nixpkgs.nixlore.dev>
In-Reply-To: <368048@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#pullrequestreview-2851074202
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds, runs, works like intended.

If it is the bug with `prefetch-yarn-deps` that is holding you back, you could try this: https://github.com/NixOS/nixpkgs/blob/31d520ee18a6ec3b95feac69d5d359bbe279361b/pkgs/by-name/el/element-desktop/update.sh#L28-L36

Diff is looking fine. I could think of some nits, most notable moving the `tabby` down to `mkDerivation`, where it is used, inlining it, and maybe moving `meta` to the end of the derivation. This is all very much optional and not even a set in stone rule yet, so I don't think any of it should be a blocker.

Only thing is, for this to be able to work when merged into master, a newer version of `electron` should be used, as [it's been removed](https://github.com/NixOS/nixpkgs/commit/c2488574f99acb257c6f63b2f29ceff8c1001a6d). Ideally all the way up to `electron_36` if possible, as it will only hit EOL at the end of the year. But that's about it I think.

All in all, impressive first contribution!

Reviewed-by: dtomvan <dtomvan@users.noreply.github.com>
