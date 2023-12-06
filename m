From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] geos: 3.11.2 -> 3.12.1
Date: Wed, 06 Dec 2023 13:56:07 +0000
Message-ID: <268130.c1842938107@nixpkgs.nixlore.dev>
In-Reply-To: <268130@nixpkgs.nixlore.dev>
References: <268130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268130#issuecomment-1842938107
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest adding a new derivation for GEOS 3.11 (much like 3.9 for other legacy uses: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/geos/3.9.nix) and shifting pygeos to use that as a dependency (and perhaps note either in top-level or the 3.11 derivation that this is being maintained solely for pygeos). That way pygeos can keep living for users who can't migrate to shapely, but we don't have to hold up the version bump for everyone else.

I called that 3.9 version `geos39` in all-packages, so I suppose this could be `geos311`.
