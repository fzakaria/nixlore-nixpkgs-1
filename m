From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frescobaldi: fix build; cleanup deps
Date: Wed, 07 Aug 2024 08:46:47 +0000
Message-ID: <326236.c2272949760@nixpkgs.nixlore.dev>
In-Reply-To: <326236@nixpkgs.nixlore.dev>
References: <326236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326236#issuecomment-2272949760
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the failures are related to this PR.
For one:

Result of `nixpkgs-review pr 326236` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- python311Packages.orange-widget-base
- python311Packages.orange-widget-base.dist
- python311Packages.orange3
- python311Packages.orange3.dist
- python312Packages.orange-widget-base
- python312Packages.orange-widget-base.dist
- python312Packages.orange3
- python312Packages.orange3.dist
- spyder (python312Packages.spyder)
- spyder.dist (python312Packages.spyder.dist)

  25 packages built:

- frescobaldi
- frescobaldi.dist
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- openshot-qt
- openshot-qt.dist
- python311Packages.pyqt5-stubs
- python311Packages.pyqt5-stubs.dist
- python311Packages.pywebview
- python311Packages.pywebview.dist
- python311Packages.qpageview
- python311Packages.qpageview.dist
- python311Packages.spyder
- python311Packages.spyder.dist
- python312Packages.pyqt5-stubs
- python312Packages.pyqt5-stubs.dist
- python312Packages.pywebview
- python312Packages.pywebview.dist
- qutebrowser-qt5
- qutebrowser-qt5.dist
- tribler
- vivisect
- vivisect.dist
- webmacs
- webmacs.dist

And I spot-checked `python311Packages.orange-widget-base` and `spyder` - they don't build on the base branch either, seems to be test failures.
