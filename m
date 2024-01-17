From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-check-by-name test that fails multiple validity checks
Date: Wed, 17 Jan 2024 10:23:47 +0000
Message-ID: <278687.c1895512993@nixpkgs.nixlore.dev>
In-Reply-To: <278687@nixpkgs.nixlore.dev>
References: <278687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278687#issuecomment-1895512993
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a change myself in order to align with the changes from https://github.com/NixOS/nixpkgs/commit/aa7dd0b5964f4b8b8f3bd542d2883296b249d68b.

However, now CI is failing due to the new check that makes sure all Nix files can be parsed, merged just yesterday in https://github.com/NixOS/nixpkgs/pull/279892 :sweat_smile:

We could just ignore that, because the check only checks for files _changed_ in a PR, so it wouldn't break master. Notably there's already another test case that has [an invalid Nix file](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test/nixpkgs-check-by-name/tests/ref-parse-failure/pkgs/by-name/aa/aa/invalid.nix).

I guess we could consider removing the check for invalid Nix files entirely, since that's already covered by the new CI check. I'll follow up on this myself!
