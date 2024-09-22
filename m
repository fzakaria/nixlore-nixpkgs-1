From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] playwright-test 1.47.0 -> 1.47.2 plus update script
Date: Sun, 22 Sep 2024 01:45:57 +0000
Message-ID: <343383.c2365409554@nixpkgs.nixlore.dev>
In-Reply-To: <343383@nixpkgs.nixlore.dev>
References: <343383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343383#issuecomment-2365409554
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have [update.sh](https://github.com/NixOS/nixpkgs/blob/f7bfe794a79c69c01f2dce20fb7b287ae98a96eb/pkgs/development/python-modules/playwright/update.sh) script for playwright-python that also updates playwright driver to the version used in python module https://github.com/microsoft/playwright-python/blob/65a86d90b6a1643b19544cfe1e2108863a84aa24/setup.py#L33
> 
> Can you update existing update.sh script to make it update playwright to latest patch version so instead of using driver version 1.47.0 it will update playwright to 1.47.2?

@kalekseev I meant to ask about this. From what I can tell the package you're referring to playwright-python which in nix is called just playwright has a dependency on playwright-test which in nix it's all bundled under playwright-driver along with core and browsers. Unfortunately the way this is setup it forces the main playwright which for some reason in nix is called playwright-test to be held back. For example at the moment playwright-python is still on 1.47.0 and the main playwright is on 1.47.2. I think a proper way to do this would be to have a separate playwright-driver under the pythonPackages namespace so that you can track whatever version is appropriate for playwright-python and we can freely update this to the latest as we wish. As far as I'm aware you can't use different version drivers/browsers even minor or patch.

I might be wrong here as there's no clear documentation and I've only been able to learn from browsing the source.
