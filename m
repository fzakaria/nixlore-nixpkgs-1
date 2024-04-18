From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] LXQt: update to version 2.0.0
Date: Thu, 18 Apr 2024 23:21:07 +0000
Message-ID: <305107.c2065474569@nixpkgs.nixlore.dev>
In-Reply-To: <305107@nixpkgs.nixlore.dev>
References: <305107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305107#issuecomment-2065474569
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the Wayland backend is missing at least in `lxqt-archiver`, and according to the documentation, this is because in Qt6 `qtwayland` needs to explicitly be included in the dependencies for the QPA plugin to be available. Right now the NixOS documentation suggests you should add `qtwayland` to the dependencies:

https://nixos.org/manual/nixpkgs/unstable/#qt-default-nix

Not sure what to do here: if `qtwayland` isn't added to the dependencies for each Qt 6 app, the apps will regress to using Xwayland on Wayland. However, it's possible this will eventually get fixed by #269674 instead, rendering this superfluous. Maybe worth it just to make sure there's no regression for now?
