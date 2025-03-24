From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-source-version: update cargo hash if exists
Date: Mon, 24 Mar 2025 19:25:24 +0000
Message-ID: <392827.c2749185115@nixpkgs.nixlore.dev>
In-Reply-To: <392827@nixpkgs.nixlore.dev>
References: <392827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392827#issuecomment-2749185115
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

Personally, I think I would prefer to keep the tool simple and with as little magic as possible.

Alternative would be using update script combinators, see e.g. [`librsvg`](https://github.com/NixOS/nixpkgs/blob/3ddf642adf0583864d969db49e45744ac84430e1/pkgs/development/libraries/librsvg/default.nix#L214-L243). Currently, it is a bit unwieldy but we could create a function that would hide this complexity and could be used something like `passthru.updateScript = _experimental-update-script-combinators.cargoDepsUpdateCombinator (gitUpdater {…})`

And if one is not allergic to heuristics-oriented tools, there is also [nix-update](https://github.com/Mic92/nix-update)-based `nixUpdateScript`.
