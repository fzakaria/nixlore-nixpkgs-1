From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trigger-control: unstable-2023-06-18 -> 1.5.1
Date: Fri, 01 Dec 2023 06:44:25 +0000
Message-ID: <271340.rc1411676158@nixpkgs.nixlore.dev>
In-Reply-To: <271340.rc1411621294@nixpkgs.nixlore.dev>
References: <271340@nixpkgs.nixlore.dev> <271340.rc1411621294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271340#discussion_r1411676158
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trigger-control/package.nix b/pkgs/by-name/tr/trigger-control/package.nix
> @@ -16,15 +17,17 @@ let
> [...]
>      owner = "Etaash-mathamsetty";
>      repo = "trigger-control";
> -    rev = "d457ebd9e0844cfc456bfa4fa4bb694bb8ad982a";
> -    hash = "sha256-QWhUQ8xqS8oRVF0KUpEthlrOoXmhcfEkIHauDI1/5a8=";
> +    # upstream does not use consistant tags pattern, so we use git commit hash
> +    # https://github.com/Etaash-mathamsetty/trigger-control/tags
> +    rev = "7b46e743227830d3a97720067d0a6cf20133af90";
> +    hash = "sha256-wueNjrCPWDw7iCOuXgzWZiweRc3o6SUw3xZGgm078nM=";

Fixed.

My bad. I was using `rev = "v.1.5.1"` to test the build, and then switched to `rev = "7b46e743227830d3a97720067d0a6cf20133af90"`, without noticing that `fetchFromGitHub` uses different ways to get the source code by tags and commit hash.
