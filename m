From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soulseekqt: fixed desktop file
Date: Fri, 13 Sep 2024 00:01:46 +0000
Message-ID: <338405.c2347432260@nixpkgs.nixlore.dev>
In-Reply-To: <338405@nixpkgs.nixlore.dev>
References: <338405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338405#issuecomment-2347432260
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't set `Exec` and `Icon` in xdg desktop files to absolute store paths. Various desktop environments like GNOME copy such files to `.config/autostart` when they are marked for automatic startup. There the store paths will go stale, as they are not being updated by nix. Please use the basename of the executable instead, assuming it is available in `bin/`.
