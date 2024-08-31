From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.blis: 0.7.11 -> 1.0.0
Date: Sat, 31 Aug 2024 21:22:05 +0000
Message-ID: <333221.rc1739921543@nixpkgs.nixlore.dev>
In-Reply-To: <333221.rc1737996282@nixpkgs.nixlore.dev>
References: <333221@nixpkgs.nixlore.dev> <333221.rc1737996282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333221#discussion_r1739921543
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

> It's working but shouldn't be necessary.

You mean that `nix-update` works with the current git tags OK, even without this information? From my experience, it doesn't:

https://github.com/Mic92/nix-update/issues/9#issuecomment-1058215873
