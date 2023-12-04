From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Outdated `gnomeExtensions` README.md
Date: Mon, 04 Dec 2023 13:21:30 +0000
Message-ID: <271800.c1838634887@nixpkgs.nixlore.dev>
In-Reply-To: <271800@nixpkgs.nixlore.dev>
References: <271800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271800#issuecomment-1838634887
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I see. There are some confusions, and yes the docs could be updated on these.

- `gnomeExtensions` and `gnomeXYExtensions` are different, the latter uses full UUIDs while the former uses the curated short names
- `gnomeXYExtensions` are not indexed by the search to not clutter the results with old extensions, however they should be functional nevertheless
- `gnomeExtensions` used to only contain extensions for the newest shell version, but because sometimes extensions can work on newer shell versions without modifications, we also include those which target oldstable and oldoldstable gnome. We can do this because Gnome nowadays checks the extension compatibility and using old extensions is opt-out. (Another motivation was to not break everybody's config evaluation for the two weeks until the extensions update)
