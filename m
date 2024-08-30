From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.blis: 0.7.11 -> 1.0.0
Date: Fri, 30 Aug 2024 06:04:42 +0000
Message-ID: <333221.rc1737996282@nixpkgs.nixlore.dev>
In-Reply-To: <333221.patch.8719eb45524d@nixpkgs.nixlore.dev>
References: <333221@nixpkgs.nixlore.dev> <333221.patch.8719eb45524d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333221#discussion_r1737996282
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blis/default.nix b/pkgs/development/python-modules/blis/default.nix
> @@ -51,17 +59,14 @@ buildPythonPackage rec {
> [...]
> -  passthru = {
> -    # Do not update to BLIS 0.9.x until the following issue is resolved:
> -    # https://github.com/explosion/thinc/issues/771#issuecomment-1255825935
> -    skipBulkUpdate = true;
> -    updateScript = gitUpdater {
> -      rev-prefix = "v";
> -      ignoredVersions = "0\.9\..*";
> -    };

Why not change the `rev-prefix` to `release-`? Are you sure this is not working?
