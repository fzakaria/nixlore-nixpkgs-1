From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lmstudio: 0.2.22 -> 0.2.23
Date: Fri, 24 May 2024 08:11:02 +0000
Message-ID: <310914.c2128872701@nixpkgs.nixlore.dev>
In-Reply-To: <310914@nixpkgs.nixlore.dev>
References: <310914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310914#issuecomment-2128872701
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you somehow pulled in commits, that don't belong to your branch.
https://github.com/NixOS/nixpkgs/assets/8173116/176730c2-d30a-4195-b392-ac5d99047763

Also the changes are incomplete and are not correctly distributed over the commits:

[maintainers: add cig0](https://github.com/NixOS/nixpkgs/pull/310914/commits/f8c7960cf2fadb08749ec90f4bf30baaa188f7c1) should only add your handle to [maintainers/maintainer-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix). Be aware, that this list must be ordered alphabetically, or one of the checks will fail.
[lmstudio: remove drupol from maintainers](https://github.com/NixOS/nixpkgs/pull/310914/commits/da46df28dc984931a7765fc5457694430cc96d40) also does the actual update, which should go into [lmstudio: 0.2.22 -> 0.2.23](https://github.com/NixOS/nixpkgs/pull/310914/commits/1b09439e981304459597a3783a86ba81279fe92a).

Best case would be to also add your own maintainer handle in a separate commit named like "lmstudio: adding cig0 to maintainers".

Also have a look at the failing check.

  If you want to figure it out yourself first, you can have a look at the failing test. Otherwise, I got the reason written in the spoiler here 😸
You call <pre>./darwin</pre> without the revision variable  <pre>then callPackage ./darwin.nix { inherit pname version meta; }</pre>
but you should: <pre>then callPackage ./darwin.nix { inherit pname version »revision« meta; }</pre>

 Edit: @cig0 did this reach you? If you lost interest, I can take over and create a new PR with an update.
