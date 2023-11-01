From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: fix static paths when not using dynamic parts
Date: Wed, 01 Nov 2023 21:11:41 +0000
Message-ID: <264849.c1789693969@nixpkgs.nixlore.dev>
In-Reply-To: <264849@nixpkgs.nixlore.dev>
References: <264849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264849#issuecomment-1789693969
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> related?

Yes.

~Please note that this PR would silently break the functionality of providing both dynamic and static paths.~

Apologies, I was too hasty in reading. 

Still, I prefer my version, because it makes for fewer different variants of how the paths can get passed in (the code paths for `paths = foo;` and `paths = foo; dynamicFilesFrom = "${pkgs.coreutils}/bin/true";` are very similar).
