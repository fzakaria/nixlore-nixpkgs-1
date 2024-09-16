From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Potentially deprecate or change source for Duckstation due to License Change
Date: Mon, 16 Sep 2024 22:42:30 +0000
Message-ID: <341915.c2354155971@nixpkgs.nixlore.dev>
In-Reply-To: <341915@nixpkgs.nixlore.dev>
References: <341915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341915#issuecomment-2354155971
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see why that'd be necessary. Packages usually install their license into their `share/` directory. A bunch of our packages already do this by default, no action required.

My concern is with the global - not merely mass - rebuild.

To begin with, each possible `src` should have its `meta.license` clearly set.
After that, we need to calculate the interactions among the `*Inputs`, all of them - possibly expanding it to all `derivation` machinery -, so that we can determine the license of outputs.

With all this info, we can establish the course of action.

In order to not generate a global rebuild and not flooding the already-established `/nix/store/`, I am thinking in something like `outputs = [ . . . "licenses"];` and a passthru.
