From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: allow duplicated dependencies
Date: Sat, 21 Feb 2026 18:29:25 +0000
Message-ID: <387337.c3939212115@nixpkgs.nixlore.dev>
In-Reply-To: <387337@nixpkgs.nixlore.dev>
References: <387337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387337#issuecomment-3939212115
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Holy... this actually got merged.

For the record: since this is not exactly backportable (in its current form), packages in stable still need to use the `$cargoDepsCopy/pname-version` instead of `$cargoDepsCopy/*/pname-version` in their patches. So look out for this when backporting changes in the touched packages.

Also, packages that do patching to their lockfiles and also want to backport version updates probably have to carry the patches until 25.11 goes EOL.

*I can imagine making a followup PR that adds a stable-branch-only flag to the fetcher that could opt in to the new behaviour on stable, too.
But I'll not work on it unless there is a demand for it.*
