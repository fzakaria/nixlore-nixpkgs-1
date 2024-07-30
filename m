From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should "unused code" that are "useful" in a file be removed (or commented out)?
Date: Tue, 30 Jul 2024 15:47:51 +0000
Message-ID: <331085.c2258669790@nixpkgs.nixlore.dev>
In-Reply-To: <331085@nixpkgs.nixlore.dev>
References: <331085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331085#issuecomment-2258669790
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My 0.5 NOK:

1. I read `maintainers = with lib.maintainers; [ ];` as a friendly open invitation, while `maintainers = [ ];` as a sad state of reality. I want people to join the project hence I very much prefer the former.
2. If such a function is commented out i am much more likely to not find it if needed. I prefer dead code whose affordance is obvious, over dead comments which requires people who remember the history to stick around and make the decision of reviving or removing the dead code comment.
3. The moment `{ ... }@args` is a part of the picture, static analysis tend to fail. This is at least my experience with deadnix. nixf-tidy must detect this and silence false warnings, at least when run in nixpkgs CI.
