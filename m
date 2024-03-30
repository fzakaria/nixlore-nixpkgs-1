From: "jdek" <jdek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xed: 2022.08.11 -> 2024.02.22
Date: Sat, 30 Mar 2024 03:33:52 +0000
Message-ID: <298840.c2027897082@nixpkgs.nixlore.dev>
In-Reply-To: <298840@nixpkgs.nixlore.dev>
References: <298840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298840#issuecomment-2027897082
X-GitHub-Login: jdek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that Intel rewrote history either fully or pushed the tag again or something weird like that. You can just put any version in there and it will build with the current hash because the hash matches the cache and it just pulls it. If you empty out the hash then it gives the new updated hash. I can't find a matching commit for the package in the nix cache. Here's a diff of the [mbuild.diff](https://github.com/NixOS/nixpkgs/files/14810110/mbuild.txt) store vs updated hash.  The closest I found to the nix store version is https://github.com/intelxed/mbuild/commit/8e537a3024b73f989116befeef9e6554d298cabb but it's not an exact match.

I.e. for a reason unknown, our hash in master doesn't match upstream. Updating the hash seems to be preferable since the version in cache refers to a version from 2020 (even though it's intended to point to [v2022.07.28](https://github.com/intelxed/mbuild/releases/tag/v2022.07.28).
