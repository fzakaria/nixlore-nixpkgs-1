From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move `nixpkgs-check-by-name` to a separate repository
Date: Mon, 18 Mar 2024 22:31:57 +0000
Message-ID: <286559.c2005161782@nixpkgs.nixlore.dev>
In-Reply-To: <286559@nixpkgs.nixlore.dev>
References: <286559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286559#issuecomment-2005161782
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to complete this:
- [x] Create https://github.com/NixOS/nixpkgs-check-by-name
- [x] Extract all the directories commits into the new repo
  - Extracted [history from `nixpkgs/pkgs/test/nixpkgs-check-by-name`](https://github.com/NixOS/nixpkgs/commits/55bf02190ee57fcf83490fd7b6bf7834e28c9c86/pkgs/test/nixpkgs-check-by-name)
  - Imported as [nixpkgs-check-by-name history](https://github.com/NixOS/nixpkgs-check-by-name/commits/d579e1821d56c79fd90dab34b991cc7bdab7a5c6/)
- [x] Set up branch protection on the main branch, making PRs a requirement
- [x] Add @philiptaron to the @NixOS/nixpkgs-check-by-name team, giving write access to the repo
- [x] Transfer issues
- [x] Fix the repo to work on its own
- [x] <s> Set up a Hydra project to build from the new repo</s>
  We're switching to using GitHub releases instead: https://github.com/NixOS/nixpkgs-check-by-name/pull/16
- [x] Switch Nixpkgs CI to pin releases of the new repo: https://github.com/NixOS/nixpkgs/pull/297901
- [x] Remove `pkgs/test/nixpkgs-check-by-name` (except `./script`) from Nixpkgs: https://github.com/NixOS/nixpkgs/pull/299301
