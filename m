From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] playwright-test 1.47.0 -> 1.47.2 plus update script
Date: Sun, 22 Sep 2024 06:44:28 +0000
Message-ID: <343383.c2365564545@nixpkgs.nixlore.dev>
In-Reply-To: <343383@nixpkgs.nixlore.dev>
References: <343383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343383#issuecomment-2365564545
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@humemm 

> From what I can tell the package you're referring to playwright-python which in nix is called just playwright has a dependency on playwright-test which in nix it's all bundled under playwright-driver along with core and browsers.

See a [discussion](https://github.com/NixOS/nixpkgs/pull/302759#discussion_r1584700163_) regarding wrong names for packages, would be great to address this before next release

>  the python package should not have squatted the top-level `playwright` attribute so I am onboard with the change but that needs mentioning in the release notes.
> It's too late for breaking changes for 24.05 nixos/doc/manual/release-notes/rl-2405.section.md, and nixos/doc/manual/release-notes/rl-2411.section.md does not exist yet so looks like it will have to wait.
> 


>  I think a proper way to do this would be to have a separate playwright-driver under the pythonPackages namespace so that you can track whatever version is appropriate for playwright-python and we can freely update this to the latest as we wish.

In this case nixpkgs will have two sets of playwright and related browsers.
Until we have real evidence that patch version disperancy breaks python playwright I'd keep a single playwright.
Thus in this pr I'd prefer to see update to python module update.sh script that relaxes patch version constraint allowing playwright update from 1.74.0 to 1.74.2.
