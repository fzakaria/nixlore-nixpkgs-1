From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenovo-legion: 0.0.12 -> 0.0.18 with patches in master
Date: Tue, 15 Oct 2024 07:08:30 +0000
Message-ID: <348417.c2413068633@nixpkgs.nixlore.dev>
In-Reply-To: <348417@nixpkgs.nixlore.dev>
References: <348417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348417#issuecomment-2413068633
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If you think it's a flakyness bug I could run it again.
> 
> Build log shows the error is in python-pyqt6, not lenovo-legion. Maybe we should wait several hours or days for fixing on python-pyqt6 in current master, or we may run build test against current nixos-unstable?

Seems like pyqt6 is incompatible with qt 6.8 which is in master. Either we push for upstream to move to pyside or we wait for pyqt6 to release a compatible version, it looks like it's closed source so not easily fixed from our side.

I made a PR upgrading pyqt to 6.7.1 which is the latest but it's still broken: https://github.com/NixOS/nixpkgs/pull/348697
