From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix increased build time for non-cross-compilation builds, add `ungoogled-` prefix to `chromium-unwrapped`, move stray patches to right location
Date: Mon, 11 Dec 2023 15:30:54 +0000
Message-ID: <273435.c1850313402@nixpkgs.nixlore.dev>
In-Reply-To: <273435@nixpkgs.nixlore.dev>
References: <273435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273435#issuecomment-1850313402
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 273435` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  68 packages built:

- authy
- bilibili
- bitwarden
- camunda-modeler
- chromium
- chromium.sandbox
- deltachat-desktop
- drawio
- drawio-headless
- electron
- electron_26
- electron_27
- element-desktop
- element-desktop-wayland
- fast-cli
- freetube
- geogebra6
- headset
- heroic
- heroic-unwrapped
- itch
- jitsi-meet-electron
- mattermost-desktop
- mermaid-cli
- mermaid-filter
- micropad
- nix-tour
- open-stage-control
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- percollate
- playwright-test
- pocket-casts
- podman-desktop
- pritunl-client
- puppeteer-cli
- python310Packages.mkdocs-drawio-exporter
- python310Packages.mkdocs-drawio-exporter.dist
- python310Packages.pytest-playwright
- python310Packages.pytest-playwright.dist
- python311Packages.mkdocs-drawio-exporter
- python311Packages.mkdocs-drawio-exporter.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- redisinsight
- revolt-desktop
- sharedown
- sitespeed-io
- standardnotes
- stretchly
- super-productivity
- teams-for-linux
- terra-station
- thedesk
- threema-desktop
- tutanota-desktop
- uhk-agent
- uhk-udev-rules
- uivonim
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vesktop
- vhs
- vieb
- wayback
- webcord
- webcord-vencord
- webtorrent_desktop
```bash
$ git describe --abbrev=40
24.05-pre-6917-g0838486e9183ce39398f01b221766e68b50f405c
$ nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/3d8kl96xz175rxrnijahfzpkfd8msg5x-vm-test-run-chromium-ungoogled
/nix/store/466dsmaf3sabbkiq795aix79lqjdf25d-vm-test-run-chromium-stable
```
---

fyi @yu-re-ka: this greatly reduces the time to build electron from source as well :)
