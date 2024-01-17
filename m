From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/slskd: refactor and add config file options
Date: Wed, 17 Jan 2024 03:27:52 +0000
Message-ID: <281075.c1894878368@nixpkgs.nixlore.dev>
In-Reply-To: <281075@nixpkgs.nixlore.dev>
References: <281075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281075#issuecomment-1894878368
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi! I'm wondering, why completely removing the log rotation? As logs are already captured on stdout by systemd, having them accumulate in /var/lib/slskd/logs (by default) is useless and takes more and more place…

Disabling disk logging entirely by default seems like the easier option for relying on journald, so that's what I do in https://github.com/NixOS/nixpkgs/pull/281075/files#diff-4f8169c68e06f35fdf6ca23d92d2b10f8f6d9697554e2cc6a2689019b1bac9deR473

> Also, (sorry, I think I really don't know how to be polite in English) but I'm wondering if being extensive and putting ~50 settings parameters is a good choice for maintainers. I'm not fond of rewriting the wheel, especially because the settings will change and we'll have to update those +400 SLOC reserved for settings definition.

This is a reasonable worry, but I don't think it's much of a problem in reality. slskd doesn't seem to have changed the configuration very much so far, and future changes will probably be just occasionally adding new options, and maybe renaming (so only a few lines will have to be changed, rather than the whole set). I don't think the workload will be much greater than already checking the changelog to make sure the module works.
It is a lot of options, but I don't see why these shouldn't be documented to the users. The way I see it, it's better to move as much of the work users must do into nix rather than other formats or documentation.
