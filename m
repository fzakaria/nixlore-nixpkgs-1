From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: 121.0.6167.184 -> 122.0.6261.57, chromedriver: 121.0.6167.85 -> 122.0.6261.57
Date: Wed, 21 Feb 2024 15:25:03 +0000
Message-ID: <290325.c1956937480@nixpkgs.nixlore.dev>
In-Reply-To: <290325@nixpkgs.nixlore.dev>
References: <290325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290325#issuecomment-1956937480
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to fix `chromedriver`'s src url because upstream migrated to a new bucket for their new releases. A redirect from the old url to the new one is work in progress.

I intend merge this PR shortly after ofborg eval is done and will not wait for any of the `chromedriver` maintainers approve this change/PR.

This is because
1. I essentially maintain `chromedriver` too (I am just not listed in `meta.maintainers`) due to chromium.
1. As most `chromium` releases, this is time-critical. But at least there aren't known exploits in the wild for the CVEs yet lol
1. It's a trivial change/fix
1. I tested it on all `chromedriver`-bin supported platforms (`x86_64-linux`, `x86_64-darwin`, `aarch64-darwin`)

Result of `nixpkgs-review pr 290325` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist

  20 packages built:

- aws-azure-login
- chromedriver
- chromium
- chromium.sandbox
- fast-cli
- google-chrome
- mermaid-cli
- mermaid-filter
- netflix
- percollate
- playwright-test
- puppeteer-cli
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- selendroid
- selenium-server-standalone
- sharedown
- sitespeed-io
- vhs
- wayback

---

~~~bash
# git describe --abbrev=40
24.05-pre-35242-g216f8d1a2982545f3e0624bfeca2ecc1dcb2f4a6
# nix-build nixos/tests/chromium.nix -A stable
/nix/store/206fqachd0y6c8mf46mjck2iwljciih9-vm-test-run-chromium-stable
~~~
