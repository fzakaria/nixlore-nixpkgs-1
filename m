From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Workflow "Label PR" fails for old PRs ("Artifact has expired")
Date: Mon, 16 Jun 2025 11:58:04 +0000
Message-ID: <416719.c2976296780@nixpkgs.nixlore.dev>
In-Reply-To: <416719@nixpkgs.nixlore.dev>
References: <416719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416719#issuecomment-2976296780
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This map idea only really works if we don't take eval results into account for maintainer pings - but do so only based on changed files. However, this would cause bigger changes for package sets, see [#417010](https://github.com/NixOS/nixpkgs/issues/417010).

Agree that the eval results on the PR mostly don't matter for pings.

For larger files, we do have a sneaky option we could use if we wanted: instead of only mapping files or directories to groups of people, map spans of those files also. So `polyclot` would map to this portion of `pkgs/development/lisp-modules/packages.nix`.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/lisp-modules/packages.nix#L396-L413

I'm following the lead of @lf-'s excellent tool [`nix-doc`](https://github.com/lf-/nix-doc) here, especially `nix-doc tags`.

The point is that the diff is over a section of the file, so the natural data structure for the owners can encode that detail as well without complicating the process too much.
