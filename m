From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: migrate to pkgs/by-name
Date: Sat, 07 Dec 2024 02:13:59 +0000
Message-ID: <359552.c2524809694@nixpkgs.nixlore.dev>
In-Reply-To: <359552@nixpkgs.nixlore.dev>
References: <359552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359552#issuecomment-2524809694
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode was just wondering if I was doing anything wrong with the `pkgs/by-name`-compatible multi-version support. Tried to do it similarly to `apple-sdk`, but maybe there's something better than what I came up with.

Sorry, just saw this. The reorganized derivation seems fine. FWIW `apple-sdk` uses `callPackage` instead of `override` because of the way the latter interacts with overlays. If an overlay changes `apple-sdk`, then it also changes all overrides of `apple-sdk`, which may not be desirable.
