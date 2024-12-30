From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix cross compilation
Date: Mon, 30 Dec 2024 07:12:24 +0000
Message-ID: <369171.c2565106928@nixpkgs.nixlore.dev>
In-Reply-To: <369171@nixpkgs.nixlore.dev>
References: <369171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369171#issuecomment-2565106928
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we maybe just wait for 24.3.3 then?

selfishly i'd prefer not to wait. the next update will already have to be manual (as in the updateScript will update the sources, but the resulting expression will fail during configurePhase) because of meson option changes committed upstream -- it shouldn't be complicated any more by this PR except for an extra `git rm cross_clc.patch`.

but mesa seems to release at a pretty regular 2 week-ish cadence, and with cross `unbound` being broken on master (which is part of `mesa`'s closure), fixing that before the next release is probably only beneficial to those who have also cherry-picked the unbound fix (from staging).
