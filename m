From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Fix path used by run0
Date: Sun, 22 Sep 2024 08:35:59 +0000
Message-ID: <343556.c2366078042@nixpkgs.nixlore.dev>
In-Reply-To: <343556@nixpkgs.nixlore.dev>
References: <343556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343556#issuecomment-2366078042
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is the right way to go. This updates a lot of default paths in systemd, not just the ones used for run0. We don't have `/run/current-system/sw` in there, as we want to avoid impurely picking things up, but hardcored paths.

https://www.freedesktop.org/software/systemd/man/devel/run0.html mentions it doesn't propagate `$PATH` (it's not in that list), and `nixos-rebuild switch` seems to rely on `git` being in `$PATH`. Not sure if it should hardcode a `git` in there (probably not), but you might want to explicitly pass another `PATH` to use in your `run0` invocation.
