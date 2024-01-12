From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Fri, 12 Jan 2024 20:05:56 +0000
Message-ID: <280501.rc1450881376@nixpkgs.nixlore.dev>
In-Reply-To: <280501.r1818966581@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev> <280501.r1818966581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#discussion_r1450881376
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/treesheets/default.nix b/pkgs/applications/office/treesheets/default.nix
> @@ -7,17 +7,17 @@
> [...]
> -, unstableGitUpdater
> +, gitUpdater
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "treesheets";
> -  version = "unstable-2024-01-03";
> +  version = "7398648179";

Copying from the commit description:

  For all intents and purposes, that seems to be their versioning now.

  - Last semver release 1.0.2 was more than 4 years ago
  - That's the version shown in the About dialogue
  - They previously said that they »do "releases" super infrequently or not at all«
  - Basically every commit is tagged like this, numbers are always-increasing

Due to that, I see no reason to use the `unstableGitUpdater` on this.
