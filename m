From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: add updateScript
Date: Mon, 02 Dec 2024 04:15:07 +0000
Message-ID: <358078.c2510541889@nixpkgs.nixlore.dev>
In-Reply-To: <358078@nixpkgs.nixlore.dev>
References: <358078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358078#issuecomment-2510541889
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we want to go back to vendoring the cargo.lock? The new fetcher was implemented to prevent having to do that

The new fetcher (to my knowledge) isn't compatible with the way the update script works. When using `useFetchCargoVendor`, the update scripts ignore the `cargoHash`, leaving the outdated hash in place.

If `nix-update` can be told to update the `cargoHash`, let me know and I'll update the PR to use that for the newer version.
