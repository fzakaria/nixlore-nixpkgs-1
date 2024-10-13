From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: initialize appconfig
Date: Sun, 13 Oct 2024 09:43:55 +0000
Message-ID: <348222.r2364878534@nixpkgs.nixlore.dev>
In-Reply-To: <348222@nixpkgs.nixlore.dev>
References: <348222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348222#pullrequestreview-2364878534
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This change is incomplete: we add new config, but it won't disappear when removing the relevant line making it non-declarative. The underlying design flaw here is that this will be written into a database rather than a configuration file making it effectively data instead of configuration.

We already have enough of those offenders in this module specifically and I have reservations about making it worse again (there was a time where you couldn't change the DB configuration after the initial installation).

It's fine if people want to automate this, but my answer will remain "write your own systemd unit that does `nextcloud-occ`".

:-1: from me, sorry.
