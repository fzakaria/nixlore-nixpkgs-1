From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: update to latest
Date: Sun, 16 Feb 2025 11:00:20 +0000
Message-ID: <353054.c2661377163@nixpkgs.nixlore.dev>
In-Reply-To: <353054@nixpkgs.nixlore.dev>
References: <353054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353054#issuecomment-2661377163
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't feel this should be merged. I'm currently in the process of going through nodePackages and removing as many as I can, so this contains a lot of useless updates that conflict with already pushed changes and more of my in-flight PRs. Also, we should really just have the package set frozen now, so that we can work on continuing to burn down the amount of packages in the set. Updating the set when it's already deprecated and we're encouraging people to move away from it is a bad idea, imo.

There is a [critical vulnerability in the elliptic pacakge](https://github.com/indutny/elliptic/security/advisories/GHSA-vjh7-7g9h-fjfh), of which nodePackages ships an affected version (not directly exposed, but packages inside nodePackages do depend on the vulnerable package). For security reasons, we should keep updating nodePackages until it's actually completely removed from nixpkgs.

Also, I have no idea how to find out which packages outside nodePackages are affected. I only grepped three (collabora-online, eslint, and netlistsvg), because they included it in the package-lock.json, but for most node packages, we nowadays avoid vendoring the lockfile.
