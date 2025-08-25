From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 25 Aug 2025 07:37:01 +0000
Message-ID: <413255.c3219169123@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-3219169123
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could make the derivation code a bit nicer

There was #431921 (2508.1; merged) that removes an unnecessary CMake flag and #432411 (Qt6; open) that removes more unnecessary flags and a few vendored dependencies. Might want to rebase on top of those for a bit more of a cleaner derivation, but I don't think there will be merge conflicts so it's not necessary. But other than that yeah unfortunately we're stuck until we get actual feedback :/

Also since after #432411 Qt will be optional, it might be worth considering making library forwarding optional too (e.g. `withThunks` or `withLibraryForwarding` flag that defaults to true), to allow people to avoid pulling in Xorg and Wayland dependencies e.g. on server/headless environments. But I can do that in a PR separately after this is merged.
