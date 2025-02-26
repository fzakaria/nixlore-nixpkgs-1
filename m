From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace gitUpdater with nix-update-script (part 1)
Date: Wed, 26 Feb 2025 16:15:38 +0000
Message-ID: <383218.rc1971910027@nixpkgs.nixlore.dev>
In-Reply-To: <383218.patch.f07619e43b66@nixpkgs.nixlore.dev>
References: <383218@nixpkgs.nixlore.dev> <383218.patch.f07619e43b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383218#discussion_r1971910027
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slstatus/default.nix b/pkgs/applications/misc/slstatus/default.nix
> @@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
>  
>    installFlags = [ "PREFIX=$(out)" ];
>  
> -  passthru.updateScript = gitUpdater { };
> +  passthru.updateScript = nix-update-script { };

Looking more closely into `nix-update`, this actually breaks here, because `nix-update` doesn't support arbitrary Git repos:

```
$ nix-shell maintainers/scripts/update.nix --argstr package slstatus
[...]
nix_update.errors.VersionError: Please specify the version. We can only get the latest version from
  codeberg/crates.io/gitea/github/gitlab/pypi/savannah/sourcehut/rubygems/npm projects right now
```

There may be others that would break, I didn't check, but it highlights that these are not interchangeable, and each has features the other doesn't.
