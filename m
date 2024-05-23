From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nginx: make geoip, image filter optional
Date: Thu, 23 May 2024 01:06:36 +0000
Message-ID: <313844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313844
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nginx: make geoip, image filter optional

Initial goal was to make `libgd` optional. Because it reduces nginx package size from 109.88 MiB to 41.99 MiB. (Reduction of -67.88 MiB.) [GD](https://libgd.github.io) is a library for the dynamic creation of images.

With libgd:
![nginx-with-libgd](https://github.com/NixOS/nixpkgs/assets/5861043/0f999d10-ce6d-4d8c-8666-a18c5419e861)

Without libgd:
![nginx-without-libgd](https://github.com/NixOS/nixpkgs/assets/5861043/86c26fd2-01e6-4c04-9c4e-f692b0951c50)

Tests runs:
> nix build .#nixosTests.{nginx,nginx-auth,nginx-etag,nginx-etag-compression,nginx-globalredirect,nginx-proxyprotocol,nginx-pubhtml,nginx-sso,nginx-status-page,nginx-unix-socket}

CC nginx: @fpletz @raitobezarius

---
GitHub: https://github.com/NixOS/nixpkgs/pull/313844
base-commit: 1a082d42b27d36c607033ec1b7904c28870bef48
