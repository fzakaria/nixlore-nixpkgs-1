From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kikit
Date: Mon, 08 Jul 2024 15:44:45 +0000
Message-ID: <325220.c2214482495@nixpkgs.nixlore.dev>
In-Reply-To: <325220@nixpkgs.nixlore.dev>
References: <325220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325220#issuecomment-2214482495
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`shapely_1_8`:
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python311Packages.shapely_1_8.x86_64-linux

Seems like https://github.com/NixOS/nixpkgs/pull/317722 (minor bump to `geos_3_11` broke it).
Confirmed on current master that reverting f4e79757df1a0822d41504e504857bb3e3548d90 passes that test and builds `shapely_1_8`.
From reading it was already discovered before in previous attempt:
https://github.com/NixOS/nixpkgs/pull/240229
but now it shows up in `geos_3_11` minor version bump too.
Linked upstream issue about it breaking test in fedora seems to have ended with just backporting fixes to tests:
https://github.com/shapely/shapely/issues/1855
cc @imincik maybe
