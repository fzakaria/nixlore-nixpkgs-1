From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: avoid flaky tests
Date: Sun, 12 Jan 2025 09:17:25 +0000
Message-ID: <373130.c2585654722@nixpkgs.nixlore.dev>
In-Reply-To: <373130@nixpkgs.nixlore.dev>
References: <373130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373130#issuecomment-2585654722
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did this fail on the nixpkgs builder / hydra? If it didn't, then i don't think it is a significant concern since everyone can and will be downloading from the cache?

This didn't get built on hydra yet, but I got failing builds myself on 2 out of 3 machines that I tested this on, so I think it's better to avoid the potential churn.

If it fails to build on hydra, the channel will still advance (since this isn't a channel blocker) and everyone will end up having to build locally, which is annoying.
