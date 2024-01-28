From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Sun, 28 Jan 2024 10:38:00 +0000
Message-ID: <270727.c1913549935@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1913549935
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But that is not a good solution in general, paths in nixpkgs / nixos simply do not adhere to a normal form

Maybe they should, can't you otherwise define both environment.etc."/X11/xorg.conf.d/10-evdev.conf" and environment.etc."X11/xorg.conf.d/10-evdev.conf" at the same time? (What would that do?)

But yeah, in any case I think this shouldn't be relied upon and the python script should probably use a more robust path construction method that at least strips out multiple slashes. os.path.join could maybe work.
