From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyocera-3500-4500: reorder source URLs
Date: Mon, 25 Nov 2024 12:17:40 +0000
Message-ID: <358959.c2497861419@nixpkgs.nixlore.dev>
In-Reply-To: <358959@nixpkgs.nixlore.dev>
References: <358959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358959#issuecomment-2497861419
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other possible approach here would be to rewrite the logic some more, e.g. rewriting `fetchurl` for this derivation to add testing the checksum of the downloaded file during the derivation build, and using a different URL if the downloaded checksum doesn't match as well as if curl reports a download error. I don't think that would be desperately difficult, but I expect it's not worth the added complexity for this (clearly relatively unusual) scenario.
