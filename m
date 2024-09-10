From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] by-name-overlay: don't include empty directories
Date: Tue, 10 Sep 2024 03:41:26 +0000
Message-ID: <340778.c2339545743@nixpkgs.nixlore.dev>
In-Reply-To: <340778@nixpkgs.nixlore.dev>
References: <340778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340778#issuecomment-2339545743
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fix for the issue is nice, but it's a tricky call as to whether it's worth it for the evaluation time increase. I'm on the edge!

On one hand, I *think* (but haven't tested) that this shouldn't be an issue with nix3 commands, on the other, I feel like nixpkgs already has made compromises to support pre nix3 commands...

Like personally, I lean not making nixpkgs slower here, or perhaps just refactoring this? Alternatively, maybe it's possible to make a fix that instead of doing file IO on all packages in by-name runs some `git ls-files` to find if there are any empty repositories not tracked by git, that would make the check a one time thing instead of a N time thing?

EDIT: Alternatively, if there is a way to only check folders that aren't empty (i.e. are visible to git) maybe there is a more elegant solution in that directon?
