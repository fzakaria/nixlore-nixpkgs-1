From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes when opened
Date: Sun, 24 Dec 2023 11:05:08 +0000
Message-ID: <275384.c1868490502@nixpkgs.nixlore.dev>
In-Reply-To: <275384@nixpkgs.nixlore.dev>
References: <275384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275384#issuecomment-1868490502
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just how sddm chooses to place the x authority cookie. lightdm puts it in `~/.Xauthority`, gdm puts it in `/run/user/<uid>` somewhere, and sddm puts it in `/tmp/xauth_<random characters>`. It normally doesn't actually matter where it puts it as long as the `XAUTHORITY` environment variable contains the path to it.

The problem here was that I changed the steam package's fhs environment to run with a separate `/tmp` in order to workaround a steam bug, and that broke sddm's placement.

The fix has now reached `nixos-unstable`, incidentally, so there should be no need to switch anymore. :-)
