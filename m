From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Tue, 09 Apr 2024 11:20:20 +0000
Message-ID: <302759.c2044795462@nixpkgs.nixlore.dev>
In-Reply-To: <302759@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#issuecomment-2044795462
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you going to do so? Otherwise, I could take a look at it next week. Ideally, version should be kept in sync with the driver via update.sh as well.

@phaer don't know if I will have time to work on this PR this week, feel free to work on it.

BTW After recent changes it looks like playwright, playwright-test, playwright-driver were unified as single package `playwright` so we should review these options:
- replace playwright-test and playwright-driver with playwright
- move python version of playwright out of global packages into pythonPackages and replace it with this package.
- `playwright-python` should use `${playwright}/cli.js` as driver
- `update.sh` should use [browser.json](https://github.com/microsoft/playwright/blob/main/packages/playwright-core/browsers.json) from original repository
