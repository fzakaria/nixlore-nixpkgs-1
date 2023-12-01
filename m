From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.csound-expression-typed: unbreak
Date: Fri, 01 Dec 2023 22:49:11 +0000
Message-ID: <271229.c1836881367@nixpkgs.nixlore.dev>
In-Reply-To: <271229@nixpkgs.nixlore.dev>
References: <271229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271229#issuecomment-1836881367
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To the matter on hand: You are right a change to hackage-packages.nix is not feasible. We do this with overrides. Have a look at configuration-common.nix for tons of examples.

Thanks, exactly what I was looking for.

> Secondly, we really don’t like shipping our own patches in nixpkgs. And your patch is huuuuge and it seems to contain tons of changes which are not required to make the package build.

It became very huge because I diffed the git version to the hackage version, and both platforms use different line endings.

> We should really find a better solution than that. Is there no chance that we can get a new upstream release?

The override approach allowed me to point to the git source instead of using a patch.

The compilation problem on recent GHC versions has been fixed upstream more than a year ago (https://github.com/spell-music/csound-expression/pull/68).

By now, the known ways to use the package are building from git or downgrading GHC.

Considering that nothing happens on hackage for such a long time, I think it's reasonable to provide a way for users to use the software again, which can of course be removed once hackage ships a working version.
