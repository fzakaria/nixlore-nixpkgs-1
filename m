From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: add nixpkgs-review to shell.nix
Date: Mon, 15 Jul 2024 22:09:30 +0000
Message-ID: <326832.c2229522638@nixpkgs.nixlore.dev>
In-Reply-To: <326832@nixpkgs.nixlore.dev>
References: <326832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326832#issuecomment-2229522638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Except that it has quite a few gotchas you need to know before running it:
- if ofborg hasn't computed the changed package lists yet, you need probably need 8 or 16GB free RAM at least
- PRs that have a rebuild count of one are better reviewed by building that one package
- if you haven't fine tuned nix max-jobs/cores settings you can easily produce false positives 
- per default there are no logs attached which makes it pretty hard to work with the report
- also pre-existing failures are not filtered which sometimes makes people think, that they need to fix everything 
- everything targetted towards staging should probably not be run unless you know what you are doing
- python programs are known to be broken in the shell

Don't get me wrong, it is a nice utility but you need to know when and how to use it, to make the most out of it. Blindly running it against every change or PR has little benefit.
