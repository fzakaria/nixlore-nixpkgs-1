From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Thu, 30 Nov 2023 03:40:25 +0000
Message-ID: <269356.rc1410118559@nixpkgs.nixlore.dev>
In-Reply-To: <269356.rc1406999648@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.rc1406999648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1410118559
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-attrpaths-superset.nix b/pkgs/top-level/release-attrpaths-superset.nix
> @@ -0,0 +1,126 @@
> +# This expression will, as efficiently as possible, dump a

I want to point out that `pkg.recurseForRelease==true`, `pkg.recurseForRelease==false`, and `!(pkg?recurseForRelease)` do three different things.

I'll split this into `__attrsFailEvaluation` and `__recurseIntoDerivation`.  We can make further changes if that doesn't look right.
