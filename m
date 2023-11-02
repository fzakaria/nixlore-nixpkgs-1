From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: fix static paths when not using dynamic parts
Date: Thu, 02 Nov 2023 18:25:41 +0000
Message-ID: <264849.c1791304878@nixpkgs.nixlore.dev>
In-Reply-To: <264849@nixpkgs.nixlore.dev>
References: <264849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264849#issuecomment-1791304878
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was wrong and edited the comment.

@robryk Ah, didn't see the edit.

> I'll amend that testcase to verify that things do continue to work
> alright once I get to it.

I also had a second look at the test, and we do indeed already verify that both static and dynamic paths end up in the backup. So nothing to amend there.

> Still, I prefer my version, because it makes for fewer different variants of how the paths can get passed in (the code paths for paths = foo; and paths = foo; dynamicFilesFrom = "${pkgs.coreutils}/bin/true"; are very similar).

True. Mine has the benefit that there is no need for a pre-command though. Whether that is worth the additional complexity... dunno. I ultimately don't mind much which of both PRs gets accepted.
