From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Tue, 30 Apr 2024 12:17:02 +0000
Message-ID: <302759.rc1584700163@nixpkgs.nixlore.dev>
In-Reply-To: <302759.patch.4519015fd06f@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev> <302759.patch.4519015fd06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#discussion_r1584700163
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11943,10 +11943,9 @@ with pkgs;
>  
>    playbar2 = libsForQt5.callPackage ../applications/audio/playbar2 { };
>  
> -  playwright = with python3Packages; toPythonApplication playwright;
> +  playwright = (callPackage ../development/web/playwright/driver.nix { }).playwright;

the python package should not have squatted the top-level `playwright` attribute so I am onboard with the change but that needs mentioning in the release notes.
It's too late for breaking changes for 24.05 nixos/doc/manual/release-notes/rl-2405.section.md, and nixos/doc/manual/release-notes/rl-2411.section.md does not exist yet so looks like it will have to wait.
