From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.stem: 1.8.2 -> 1.8.3-unstable-2024-02-11
Date: Mon, 12 Feb 2024 06:54:04 +0000
Message-ID: <288213.c1938138931@nixpkgs.nixlore.dev>
In-Reply-To: <288213@nixpkgs.nixlore.dev>
References: <288213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288213#issuecomment-1938138931
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Darwin is not yet fixed: [logs.ofborg.org/?key=nixos/nixpkgs.288213&attempt_id=e30d2db2-6af4-4d6a-98cf-3634429103a2](https://logs.ofborg.org/?key=nixos/nixpkgs.288213&attempt_id=e30d2db2-6af4-4d6a-98cf-3634429103a2)
>
> I don't have access to a Darwin builder right now. Let's fix that in a separate PR.

Agreed! Note again that darwin was already broken before this patch. And I have no knowledge of darwin... Did some random googling and the failure seems mysterious to me.

I think this is ready: Result of `nixpkgs-review pr 288213` run on `x86_64-linux`:

  6 packages failed to build (all already failing before this patch):

- maigret
- maigret.dist
- python312Packages.stem
- python312Packages.stem.dist
- python312Packages.torrequest
- python312Packages.torrequest.dist

  16 packages built (in particular `qutebrowser` is fixed):

- electron-cash
- electron-cash.dist
- nyx
- nyx.dist
- onioncircuits
- onioncircuits.dist
- prometheus-tor-exporter
- python311Packages.stem
- python311Packages.stem.dist
- python311Packages.torrequest
- python311Packages.torrequest.dist
- qutebrowser
- qutebrowser-qt5
- qutebrowser-qt5.dist
- qutebrowser.dist
- sherlock

**Update:** I have sent a fix for darwin upstream in https://github.com/torproject/stem/pull/152. @dotlambda
