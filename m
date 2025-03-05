From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feedbackd: 0.4.1 -> 0.7.0
Date: Wed, 05 Mar 2025 16:28:34 +0000
Message-ID: <385050.c2701456199@nixpkgs.nixlore.dev>
In-Reply-To: <385050@nixpkgs.nixlore.dev>
References: <385050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385050#issuecomment-2701456199
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can't reproduce the `calls` failure:
```
$ git remote add Luflosi git@github.com:Luflosi/nixpkgs.git
$ git fetch Luflosi update/feedbackd
$ git checkout update/feedbackd
$ git show
commit d3d77fbad043f37de345ad9e665c68293f4e261c (HEAD -> update/feedbackd, Luflosi/update/feedbackd)
Author: Luflosi <luflosi@luflosi.de>
Date:   2025-02-25 14:54:01 +0100

    feedbackd: 0.4.1 -> 0.7.0

    https://source.puri.sm/Librem5/feedbackd/-/releases/v0.5.0
    https://source.puri.sm/Librem5/feedbackd/-/releases/v0.6.0
    https://source.puri.sm/Librem5/feedbackd/-/releases/v0.7.0

    Release v0.5.0 mentions a new systemd unit "fbd-alert-slider" but I did not attempt to make it work as I don't have such a device.
$ nix-build -A calls
/nix/store/v9dxz14ryn6rpg9757lpahhc7w042mhc-calls-47.0
```
if the bwrap stuff in `calls` is causing problems though: bwrap is used there because calls does its own DNS via sofia-sip instead of glibc/nss: one of the tests tries to resolve the hostname to an IP address, and since the test environment doesn't host a DNS server bwrap is used to mock the hostname to be "127.0.0.1", and thereby remove the test's dependency on DNS. it's a total hack, just to fix _one_ test: if it's too burdensome then should be fine to remove the bwrap stuff from `checkPhase`, build `calls`, and then manually disable whichever specific test it is that fails without it.
