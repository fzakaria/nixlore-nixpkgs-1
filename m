From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] phoc: 0.31.0 -> 0.35.0
Date: Tue, 06 Feb 2024 08:56:18 +0000
Message-ID: <285487.c1929051471@nixpkgs.nixlore.dev>
In-Reply-To: <285487@nixpkgs.nixlore.dev>
References: <285487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285487#issuecomment-1929051471
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out the reason for missing desktop launchers: My own configuration had broken the `PATH` setting for `sm.puri.Phosh.service`, meaning that only desktop entries with absolute paths in `ExecStart=` were available.

In the process, I realised that we have `XDG_CURRENT_DESKTOP=GNOME` set as a default by `gnome-session`. This is fixed by copying more settings from upstream `phosh.service`.
