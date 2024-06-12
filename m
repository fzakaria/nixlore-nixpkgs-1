From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chromedriver,chromium: 125.0.6422.141 -> 126.0.6478.55, rebase patches, extend tarball exclude
Date: Wed, 12 Jun 2024 13:26:03 +0000
Message-ID: <319193.c2163007828@nixpkgs.nixlore.dev>
In-Reply-To: <319193@nixpkgs.nixlore.dev>
References: <319193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319193#issuecomment-2163007828
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 319193` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages built:

- aws-azure-login
- chromedriver
- chromium
- chromium.sandbox
- fast-cli
- grafana-kiosk
- mermaid-cli
- mermaid-filter
- percollate
- playwright-test
- puppeteer-cli
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- selendroid
- selenium-server-standalone
- sharedown
- single-file-cli
- sitespeed-io
- vhs
- wayback

~~~shell
# git describe --abbrev=40
24.05-pre-86657-g698c1d1aeb6a1dc2d86f2fc1e9c418379e90a2e8
# nix-build nixos/tests/chromium.nix -A stable
/nix/store/za6yxs5hjcirwbm57n5q9l5zq6nyaxq3-vm-test-run-chromium-stable
~~~

Video playback under wayland seems to work, but repeats the same console line over and over.
Should be fine for now, but something we need to keep an eye on.

~~~
[1164835:1164973:0612/151914.875133:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= YUV_420_BIPLANAR and usage=SCANOUT_CPU_READ_WRITE
[1164835:1164973:0612/151914.875324:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= YUV_420_BIPLANAR and usage=SCANOUT_CPU_READ_WRITE
[1164835:1164973:0612/151914.876169:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= YUV_420_BIPLANAR and usage=SCANOUT_CPU_READ_WRITE
[1164835:1164973:0612/151914.888329:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= YUV_420_BIPLANAR and usage=SCANOUT_CPU_READ_WRITE
~~~
