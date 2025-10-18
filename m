From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubpm: 1.10.0 -> 1.12.0
Date: Sat, 18 Oct 2025 01:13:00 +0000
Message-ID: <395973.r3352426248@nixpkgs.nixlore.dev>
In-Reply-To: <395973@nixpkgs.nixlore.dev>
References: <395973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395973#pullrequestreview-3352426248
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The build is currently failing due to the following issue:

> WARNING: Failure to find: ../../../../shared/hidapi/linux/hid.c

The reason this occurs is that upstream transitioned from directly vendoring `hidapi` to using it as a Git `submodule` in this [commit](https://codeberg.org/LazyT/ubpm/commit/ff5fb04572584f22c7ca79cc9836d43c620aea99).

This change was introduced after version 1.10.0, as shown in the [change log](https://codeberg.org/LazyT/ubpm/compare/1.10.0...master), and is therefore relevant to this update.

Since some time has passed since this PR was opened, upstream has released v1.13.0. I recommend updating the PR to track this newer version.
