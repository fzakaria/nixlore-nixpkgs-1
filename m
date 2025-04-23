From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: fix nixpkgs-manual not being built under `index.html`
Date: Wed, 23 Apr 2025 12:17:00 +0000
Message-ID: <400816.c2824094728@nixpkgs.nixlore.dev>
In-Reply-To: <400816@nixpkgs.nixlore.dev>
References: <400816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400816#issuecomment-2824094728
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, I read those commits wrong. It seems like it was always `manual.html` to begin with, and the derivation was just not generated there, causing the issues. [This](https://github.com/NixOS/nixpkgs/blob/b5dc82844f7d0bb2c9c38b9b696de68e6be23d8d/doc/common.nix) is what `common.indexPath` used to be set to.

The question would be now, do we want it named `manual.html`? I can't find where this specific derivation is being used within nixpkgs, so I'd assume naming it `index.html` wouldn't change a lot..?

EDIT: The `redirects.json` still mention `index.html` in master (and have been for a while), so that leads me to believe `manual.html` was never supposed to be.
