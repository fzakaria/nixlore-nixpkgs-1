From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestudio: 0-unstable-2024-11-18 -> 0.12-unstable-2025-03-08
Date: Tue, 08 Apr 2025 20:13:52 +0000
Message-ID: <396950.rc2033952596@nixpkgs.nixlore.dev>
In-Reply-To: <396950.patch.420f521ddea2@nixpkgs.nixlore.dev>
References: <396950@nixpkgs.nixlore.dev> <396950.patch.420f521ddea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396950#discussion_r2033952596
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
> @@ -118,7 +119,7 @@ buildNpmPackage rec {
>          rcoeurjoly
>          amerino
>        ]
> -      ++ [ lib.teams.ngi ];
> +      ++ lib.teams.ngi.members;

The eval failure for maintainers appears during Eval / Process, i.e. when comparing against the target branch. This means, that the old `++ [ lib.teams.ngi ]` will be evaluated at that time. This is not a proper maintainer entry, so `lib.teams.ngi.githubId` will not be found.

TLDR: Don't worry about the eval failure, it's actually just indicating that something *was* wrong here, but this is fixed now.
