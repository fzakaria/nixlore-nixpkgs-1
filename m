From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: 123.0.6312.122 -> 124.0.6367.60, fix M124+ build by using the vendored libwebp
Date: Thu, 18 Apr 2024 21:19:03 +0000
Message-ID: <304768.c2065341786@nixpkgs.nixlore.dev>
In-Reply-To: <304768@nixpkgs.nixlore.dev>
References: <304768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304768#issuecomment-2065341786
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay `--ozone-platform-hint=auto` and `--ozone-platform-hint=wayland` work again :)

Result of `nixpkgs-review pr 304768` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  20 packages built:

- aws-azure-login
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
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- sharedown
- single-file-cli
- sitespeed-io
- vhs
- wayback

~~~bash
# git describe --abbrev=40
24.05-pre-62320-gd9ec9a35dfcc45be442a038fde944221e843ab28

# nix-build -A stable nixos/tests/chromium.nix
/nix/store/aj4pmh37x0ncmdbaqnl5ps8fkj0gz486-vm-test-run-chromium-stable
~~~
