From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python environment with `matplotlib` and `jupyter` causes run-time Qt version conflicts in LXQt desktop environment
Date: Thu, 01 Aug 2024 22:52:00 +0000
Message-ID: <299385.c2264151106@nixpkgs.nixlore.dev>
In-Reply-To: <299385@nixpkgs.nixlore.dev>
References: <299385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299385#issuecomment-2264151106
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am on X11. So it appears to be independent of X11 vs wayland.

My information may be outdated, but your issue is a known one, and is Qt-specific. The Qt in nixpkgs is setup to use `QT_PLUGIN_PATH` environment variable set by `wrapQtAppsHook`. In that approach, no qt backend can work from a normal "python3" invocation.
