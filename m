From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: 123.0.6312.122 -> 124.0.6367.60, fix M124+ build by using the vendored libwebp
Date: Thu, 18 Apr 2024 16:48:41 +0000
Message-ID: <304768.c2064528624@nixpkgs.nixlore.dev>
In-Reply-To: <304768@nixpkgs.nixlore.dev>
References: <304768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304768#issuecomment-2064528624
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

---

Manual testing on wayland (wlroots, sway) failed.
Looks like ozone is having some issues.

`--ozone-platform-hint=x11` works, while `--ozone-platform-hint=wayland` spawns an empty, transparent window, with no window decoration.

The VM test on the other hand passes, because it's x11 only:

~~~bash
# git describe --abbrev=40
24.05-pre-61968-g3b11cc57660b6db07b13a91c9338f33035072252

# nix-build -A stable nixos/tests/chromium.nix
/nix/store/mb6axl86yvq4v18viqw63ymw7r59hbb5-vm-test-run-chromium-stable
~~~
