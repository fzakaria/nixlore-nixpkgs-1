From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Mon, 15 Jul 2024 13:32:17 +0000
Message-ID: <326272.c2228516244@nixpkgs.nixlore.dev>
In-Reply-To: <326272@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#issuecomment-2228516244
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pitkling Thanks for working on this! I tried the changes on your branch, but I'm getting a test failure locally:
> [..]
> Any idea why this is happening?

Not sure what's the problem. Which NixOS branch are you on? If you're on unstable, maybe it is related to or has some interplay with recent updates to fprintd (see issues #325836 and #326105)? While those are for fprintd and not fprintd-tod, the latter is an overwrite of the former. The fix for those issues (0cecec07191f99c5e7ca43ebf06dad966f09fb61) seems to add a patch. Maybe your NixOS branch does not yet have that patch or that patch has problems with fprintd 1.90 (which seems to be the version used by fprint-tod). Anyway, these are just some quick first guesses, didn't have time to take a closer look yet.

I'm using this on NixOS 24.05 (with some minor, unrelated patches/unstable packages) and didn't see any problems with the fprintd tests.
