From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: install proper session .desktop files for both xorg and wayland
Date: Fri, 07 Jun 2024 20:54:28 +0000
Message-ID: <316239.c2155529439@nixpkgs.nixlore.dev>
In-Reply-To: <316239@nixpkgs.nixlore.dev>
References: <316239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316239#issuecomment-2155529439
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I believe I have now (finally) arrived at a working and much cleaner solution!
* I removed the wrapper since we weren't actually using it anyway (we built a separate new env for display managers and we added the unwrapped package to `environment.systemPackages`).
* The `extraPackages` are now nicely added to the dependencies of Qtile itself, making https://github.com/NixOS/nixpkgs/pull/299843 a thing of the past (I hope).
* The `finalPackage` (which optionally contains `qtile-extras` and other dependencies) is used for both display managers and added to $PATH (the latter makes commands like `qtile check` work).
* If a `configFile` is provided, it is symlinked to `/etc/xdg/qtile/config.py`, which is automatically used by Qtile if `~/.config/qtile/config.py` isn't found.
